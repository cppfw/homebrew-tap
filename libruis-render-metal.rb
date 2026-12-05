class LibruisRenderMetal < Formula
  desc "Metal renderer for the ruis GUI library."
  homepage "https://github.com/cppfw/ruis-render-metal"
  url "https://github.com/cppfw/ruis-render-metal/archive/1.0.2.tar.gz"
  sha256 "ed92e4caf400cbf3a5a5a5eabac6007bd770f12c15d03bc56bbf1d13900be10a"

  depends_on "prorab" => :build
  depends_on "prorab-extra" => :build
  depends_on "libruis"
  depends_on "libutki"
  depends_on "librasterimage"
  depends_on "libr4"

  # use gmake here because otherwise homebrew uses default Mac's make which is of too old version 3.81
  def install
    ENV['PATH'] += ":#{ENV['HOMEBREW_PREFIX']}/bin"
    system "#{ENV['HOMEBREW_PREFIX']}/opt/make/libexec/gnubin/make", "--include-dir=#{ENV['HOMEBREW_PREFIX']}/include", "install", "PREFIX=#{prefix}", "lint=off"
  end

  test do
    system "#{ENV['HOMEBREW_PREFIX']}/opt/make/libexec/gnubin/make", "--include-dir=#{ENV['HOMEBREW_PREFIX']}/include", "test"
  end
end
