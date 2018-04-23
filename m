From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpgme: 1.10.0 -> 1.11.1
Date: Mon, 23 Apr 2018 21:05:49 +0000
Message-ID: <39369.c383722880@nixpkgs.nixlore.dev>
In-Reply-To: <39369@nixpkgs.nixlore.dev>
References: <39369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39369#issuecomment-383722880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39369&attempt_id=fa4bef65-821e-43c5-8835-7cbd0e33c48f)

Attempted: gpgme

The following builds were skipped because they don't evaluate on x86_64-darwin: systemd

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/3vzxjx12lrwvfg458r32kd1lannfsvxw-gpgme-1.11.1/lib': Directory not empty
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3vzxjx12lrwvfg458r32kd1lannfsvxw-gpgme-1.11.1/lib
patching script interpreter paths in /nix/store/3vzxjx12lrwvfg458r32kd1lannfsvxw-gpgme-1.11.1
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pml386hfn0v2b3cn7cwf170rcic583pz-gpgme-1.11.1-dev/lib  /nix/store/pml386hfn0v2b3cn7cwf170rcic583pz-gpgme-1.11.1-dev/bin
patching script interpreter paths in /nix/store/pml386hfn0v2b3cn7cwf170rcic583pz-gpgme-1.11.1-dev
/nix/store/pml386hfn0v2b3cn7cwf170rcic583pz-gpgme-1.11.1-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/4cq7zlsqbs3l2lf7bb3vr03xxf0v2czz-bash-4.4-p12/bin/sh"
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ywqy43m7bzg854rs2w4gcqqxg6rzpffy-gpgme-1.11.1-info
```
