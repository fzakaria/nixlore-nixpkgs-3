From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Wed, 17 Oct 2018 08:40:54 +0000
Message-ID: <48596.c430541436@nixpkgs.nixlore.dev>
In-Reply-To: <48596@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#issuecomment-430541436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48596&attempt_id=bdbedcfb-cb3f-48c0-9a3a-43733b670998)

Attempted: home-assistant, speedtest-cli

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed speedtest-cli-2.0.2
/private/tmp/nix-build-python2.7-speedtest-cli-2.0.2.drv-0/speedtest-cli-2.0.2
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5w8rqzzm28m21w6874fm7m1q0cq1bird-python2.7-speedtest-cli-2.0.2/lib  /nix/store/5w8rqzzm28m21w6874fm7m1q0cq1bird-python2.7-speedtest-cli-2.0.2/bin
patching script interpreter paths in /nix/store/5w8rqzzm28m21w6874fm7m1q0cq1bird-python2.7-speedtest-cli-2.0.2
wrapping `/nix/store/5w8rqzzm28m21w6874fm7m1q0cq1bird-python2.7-speedtest-cli-2.0.2/bin/speedtest'...
/nix/store/n7cdm2his9s3srpgj8zr7w8yb1zwnxc3-homeassistant-0.77.3
/nix/store/5w8rqzzm28m21w6874fm7m1q0cq1bird-python2.7-speedtest-cli-2.0.2
```
