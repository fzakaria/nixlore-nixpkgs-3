From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Elixir: init 1.6-rc.0
Date: Tue, 26 Dec 2017 20:53:01 +0000
Message-ID: <33034.r85589698@nixpkgs.nixlore.dev>
In-Reply-To: <33034@nixpkgs.nixlore.dev>
References: <33034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33034#pullrequestreview-85589698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x71gryywb7k1fiklmsgh2hxd9z24gwcf-elixir-1.6.0-rc.0
gzipping man pages under /nix/store/x71gryywb7k1fiklmsgh2hxd9z24gwcf-elixir-1.6.0-rc.0/share/man/
stripping (with flags -S) in /nix/store/x71gryywb7k1fiklmsgh2hxd9z24gwcf-elixir-1.6.0-rc.0/lib  /nix/store/x71gryywb7k1fiklmsgh2hxd9z24gwcf-elixir-1.6.0-rc.0/bin
patching script interpreter paths in /nix/store/x71gryywb7k1fiklmsgh2hxd9z24gwcf-elixir-1.6.0-rc.0
/nix/store/x71gryywb7k1fiklmsgh2hxd9z24gwcf-elixir-1.6.0-rc.0/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/cvbdn77044rj012x7xfv1dj2dv9zqkcd-bash-4.4-p12/bin/sh"
/nix/store/x71gryywb7k1fiklmsgh2hxd9z24gwcf-elixir-1.6.0-rc.0/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/cvbdn77044rj012x7xfv1dj2dv9zqkcd-bash-4.4-p12/bin/sh"
/nix/store/x71gryywb7k1fiklmsgh2hxd9z24gwcf-elixir-1.6.0-rc.0/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/cvbdn77044rj012x7xfv1dj2dv9zqkcd-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/x71gryywb7k1fiklmsgh2hxd9z24gwcf-elixir-1.6.0-rc.0...
/nix/store/x71gryywb7k1fiklmsgh2hxd9z24gwcf-elixir-1.6.0-rc.0
```
