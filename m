From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vis: 0.3 -> 0.4
Date: Wed, 28 Feb 2018 05:06:42 +0000
Message-ID: <36085.c369123038@nixpkgs.nixlore.dev>
In-Reply-To: <36085@nixpkgs.nixlore.dev>
References: <36085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36085#issuecomment-369123038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36085&attempt_id=2442d386-a576-4153-a484-4c061449d582)

Partial log (click to expand)
```
wrapping /nix/store/5p0gwfgickw391sk0jnc9wx6ysd9dgvc-vis-0.4/bin/vis with runtime environment
post-installation fixup
gzipping man pages under /nix/store/5p0gwfgickw391sk0jnc9wx6ysd9dgvc-vis-0.4/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5p0gwfgickw391sk0jnc9wx6ysd9dgvc-vis-0.4/bin
patching script interpreter paths in /nix/store/5p0gwfgickw391sk0jnc9wx6ysd9dgvc-vis-0.4
/nix/store/5p0gwfgickw391sk0jnc9wx6ysd9dgvc-vis-0.4/bin/vis-open: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/5p0gwfgickw391sk0jnc9wx6ysd9dgvc-vis-0.4/bin/vis-clipboard: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/5p0gwfgickw391sk0jnc9wx6ysd9dgvc-vis-0.4/bin/vis-complete: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/5p0gwfgickw391sk0jnc9wx6ysd9dgvc-vis-0.4
```
