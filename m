From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.21 -> 4.1.22
Date: Thu, 14 Jun 2018 07:44:38 +0000
Message-ID: <41979.c397202982@nixpkgs.nixlore.dev>
In-Reply-To: <41979@nixpkgs.nixlore.dev>
References: <41979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41979#issuecomment-397202982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41979&attempt_id=8fb7ac01-8a7a-448f-9b57-315c0b6aee48)

Attempted: nsd

Partial log (click to expand)
```
shrinking /nix/store/cv3f36znw2zrckq1082wjf6j7vr5yzyg-nsd-4.1.22/sbin/nsd-control
shrinking /nix/store/cv3f36znw2zrckq1082wjf6j7vr5yzyg-nsd-4.1.22/sbin/nsd-checkzone
gzipping man pages under /nix/store/cv3f36znw2zrckq1082wjf6j7vr5yzyg-nsd-4.1.22/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cv3f36znw2zrckq1082wjf6j7vr5yzyg-nsd-4.1.22/sbin
patching script interpreter paths in /nix/store/cv3f36znw2zrckq1082wjf6j7vr5yzyg-nsd-4.1.22
/nix/store/cv3f36znw2zrckq1082wjf6j7vr5yzyg-nsd-4.1.22/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/cv3f36znw2zrckq1082wjf6j7vr5yzyg-nsd-4.1.22...
moving /nix/store/cv3f36znw2zrckq1082wjf6j7vr5yzyg-nsd-4.1.22/sbin/* to /nix/store/cv3f36znw2zrckq1082wjf6j7vr5yzyg-nsd-4.1.22/bin
/nix/store/cv3f36znw2zrckq1082wjf6j7vr5yzyg-nsd-4.1.22
```
