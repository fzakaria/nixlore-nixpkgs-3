From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: disable a bogus test
Date: Fri, 14 Sep 2018 18:45:51 +0000
Message-ID: <46666.c421450251@nixpkgs.nixlore.dev>
In-Reply-To: <46666@nixpkgs.nixlore.dev>
References: <46666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46666#issuecomment-421450251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46666&attempt_id=707b2c07-4142-4d77-974e-b751978c2d7d)

Attempted: findutils

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-findutils-4.6.0.drv-0/findutils-4.6.0'
post-installation fixup
gzipping man pages under /nix/store/41ylz73hgqa2ksmwgz3cf3d2vqyz0b3b-findutils-4.6.0/share/man/
strip is /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/41ylz73hgqa2ksmwgz3cf3d2vqyz0b3b-findutils-4.6.0/libexec  /nix/store/41ylz73hgqa2ksmwgz3cf3d2vqyz0b3b-findutils-4.6.0/bin
patching script interpreter paths in /nix/store/41ylz73hgqa2ksmwgz3cf3d2vqyz0b3b-findutils-4.6.0
/nix/store/41ylz73hgqa2ksmwgz3cf3d2vqyz0b3b-findutils-4.6.0/bin/updatedb: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
strip is /nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/strip
patching script interpreter paths in /nix/store/x20jd018s89alvy5p2qdmzqxmmlqr6q0-findutils-4.6.0-info
/nix/store/41ylz73hgqa2ksmwgz3cf3d2vqyz0b3b-findutils-4.6.0
```
