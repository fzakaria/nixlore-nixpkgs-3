From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.5.1 -> 1.5.2
Date: Sat, 04 Nov 2017 20:41:53 +0000
Message-ID: <31259.r74265243@nixpkgs.nixlore.dev>
In-Reply-To: <31259@nixpkgs.nixlore.dev>
References: <31259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31259#pullrequestreview-74265243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-darwin

```
post-installation fixup
gzipping man pages under /nix/store/g577a2gl0pkazrw6ym5g3aqrifvm0nsl-elixir-1.5.2/share/man/
stripping (with flags -S) in /nix/store/g577a2gl0pkazrw6ym5g3aqrifvm0nsl-elixir-1.5.2/lib  /nix/store/g577a2gl0pkazrw6ym5g3aqrifvm0nsl-elixir-1.5.2/bin
patching script interpreter paths in /nix/store/g577a2gl0pkazrw6ym5g3aqrifvm0nsl-elixir-1.5.2
/nix/store/g577a2gl0pkazrw6ym5g3aqrifvm0nsl-elixir-1.5.2/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/axikcsz4wh2qpi5zmlfsmm4jx8wm8s1g-bash-4.4-p12/bin/sh"
/nix/store/g577a2gl0pkazrw6ym5g3aqrifvm0nsl-elixir-1.5.2/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/axikcsz4wh2qpi5zmlfsmm4jx8wm8s1g-bash-4.4-p12/bin/sh"
/nix/store/g577a2gl0pkazrw6ym5g3aqrifvm0nsl-elixir-1.5.2/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/axikcsz4wh2qpi5zmlfsmm4jx8wm8s1g-bash-4.4-p12/bin/sh"
copying 1 paths...
copying path '/nix/store/g577a2gl0pkazrw6ym5g3aqrifvm0nsl-elixir-1.5.2'...
/nix/store/g577a2gl0pkazrw6ym5g3aqrifvm0nsl-elixir-1.5.2
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
