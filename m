From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.3 -> 1.9.4
Date: Sun, 04 Mar 2018 14:03:04 +0000
Message-ID: <36290.c370231571@nixpkgs.nixlore.dev>
In-Reply-To: <36290@nixpkgs.nixlore.dev>
References: <36290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36290#issuecomment-370231571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36290&attempt_id=8b125893-4402-4c8c-8c50-9a90b86c6760)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/vg0p95h0p8vf245wf31ac3ws7g416cch-mutt-1.9.4/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vg0p95h0p8vf245wf31ac3ws7g416cch-mutt-1.9.4/bin
patching script interpreter paths in /nix/store/vg0p95h0p8vf245wf31ac3ws7g416cch-mutt-1.9.4
/nix/store/vg0p95h0p8vf245wf31ac3ws7g416cch-mutt-1.9.4/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/vg0p95h0p8vf245wf31ac3ws7g416cch-mutt-1.9.4/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/vg0p95h0p8vf245wf31ac3ws7g416cch-mutt-1.9.4
/nix/store/vg0p95h0p8vf245wf31ac3ws7g416cch-mutt-1.9.4/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/zdy8xlih8znc7kkgdwhsih504hy8c8w0-perl-5.24.3/bin/perl -w"
```
