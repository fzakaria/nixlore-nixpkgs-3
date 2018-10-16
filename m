From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Tue, 16 Oct 2018 23:07:16 +0000
Message-ID: <48596.c430432069@nixpkgs.nixlore.dev>
In-Reply-To: <48596@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#issuecomment-430432069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48596&attempt_id=387283d9-5576-4df8-9526-09f0781f4d93)

Attempted: python3Packages.speedtest-cli

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed speedtest-cli-2.0.2
/private/tmp/nix-build-python3.6-speedtest-cli-2.0.2.drv-0/speedtest-cli-2.0.2
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2/lib  /nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2/bin
patching script interpreter paths in /nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2
wrapping `/nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2/bin/speedtest'...
wrapping `/nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2/bin/speedtest-cli'...
/nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2
```
