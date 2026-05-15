class KindleDailyViewer < Formula
  desc "Serve Obsidian daily notes as plain HTML for e-ink browsers"
  homepage "https://github.com/xinyun2020/kindle-daily-viewer"
  url "https://github.com/xinyun2020/kindle-daily-viewer/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "03c7c3ae9507191bee2f9ea636eb82e5d23021011ebd6cb0c6e9b3d7aaaa0bab"
  license "MIT"

  depends_on "python@3.12"

  bottle :unneeded

  def install
    libexec.install "kindle_daily_viewer.py"
    share.install "config.env.example" => "kdv/config.env.example"
    (bin/"kdv").write_env_script libexec/"kindle_daily_viewer.py",
      PATH: "#{Formula["python@3.12"].opt_bin}:$PATH"
  end

  service do
    run [opt_bin / "kdv"]
    keep_alive true
    working_dir Dir.home
    log_path var / "log/kdv.log"
    error_log_path var / "log/kdv.err"
    environment_variables PATH: std_service_path_env
  end

  def caveats
    <<~EOS
      Before first run, create your config:
        mkdir -p ~/.config/kdv
        cp #{share}/kdv/config.env.example ~/.config/kdv/config.env
        # Edit and set KDV_VAULT to your Obsidian vault path

      To auto-start on login:
        brew services start kindle-daily-viewer

      Then open http://your-mac-ip:8080/ on your Kindle.
    EOS
  end

  test do
    assert_predicate bin/"kdv", :exist?
    output = shell_output("#{bin}/kdv 2>&1", 1)
    assert_match "KDV_VAULT", output
  end
end
