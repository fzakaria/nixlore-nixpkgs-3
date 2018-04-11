From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: 0.10.2 -> 0.10.3.1
Date: Wed, 11 Apr 2018 07:48:32 +0000
Message-ID: <38734.c380360440@nixpkgs.nixlore.dev>
In-Reply-To: <38734@nixpkgs.nixlore.dev>
References: <38734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38734#issuecomment-380360440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38734&attempt_id=8e9f1385-765d-450e-958e-538bda32f793)

Attempted: fail2ban

Partial log (click to expand)
```
Successfully installed fail2ban-0.10.3.fix1
/private/tmp/nix-build-fail2ban-0.10.3.1.drv-0/source
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rf7hrw2dnwqrf2pbwb797whdbirdnspd-fail2ban-0.10.3.1/lib  /nix/store/rf7hrw2dnwqrf2pbwb797whdbirdnspd-fail2ban-0.10.3.1/bin
patching script interpreter paths in /nix/store/rf7hrw2dnwqrf2pbwb797whdbirdnspd-fail2ban-0.10.3.1
wrapping `/nix/store/rf7hrw2dnwqrf2pbwb797whdbirdnspd-fail2ban-0.10.3.1/bin/fail2ban-client'...
wrapping `/nix/store/rf7hrw2dnwqrf2pbwb797whdbirdnspd-fail2ban-0.10.3.1/bin/fail2ban-regex'...
wrapping `/nix/store/rf7hrw2dnwqrf2pbwb797whdbirdnspd-fail2ban-0.10.3.1/bin/fail2ban-server'...
wrapping `/nix/store/rf7hrw2dnwqrf2pbwb797whdbirdnspd-fail2ban-0.10.3.1/bin/fail2ban-testcases'...
```
