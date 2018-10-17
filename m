From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Wed, 17 Oct 2018 15:11:25 +0000
Message-ID: <48596.c430668400@nixpkgs.nixlore.dev>
In-Reply-To: <48596@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#issuecomment-430668400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48596&attempt_id=d6f6d75d-cc4c-4b33-9f34-de11345bf0a6)

Attempted: home-assistant, speedtest-cli

Partial log (click to expand)
```
Successfully installed speedtest-cli-2.0.2
/private/tmp/nix-build-python3.6-speedtest-cli-2.0.2.drv-0/speedtest-cli-2.0.2
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2/lib  /nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2/bin
patching script interpreter paths in /nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2
wrapping `/nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2/bin/speedtest'...
wrapping `/nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2/bin/speedtest-cli'...
/nix/store/n7cdm2his9s3srpgj8zr7w8yb1zwnxc3-homeassistant-0.77.3
/nix/store/9z6lr56mah858f12bv8ac80bl9yj6d7q-python3.6-speedtest-cli-2.0.2
```
