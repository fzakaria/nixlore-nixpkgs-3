From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 158 -> 159
Date: Thu, 14 Jun 2018 10:52:57 +0000
Message-ID: <41992.c397253922@nixpkgs.nixlore.dev>
In-Reply-To: <41992@nixpkgs.nixlore.dev>
References: <41992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41992#issuecomment-397253922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41992&attempt_id=788203ef-1222-46cd-b7f7-2d2cbe653015)

Attempted: mcelog

Partial log (click to expand)
```
/nix/store/cb40l2kslmy5lr78j30h74d1mbpa6bxv-mcelog-159/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/cb40l2kslmy5lr78j30h74d1mbpa6bxv-mcelog-159/etc/mcelog/page-error-post-sync-soft-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/cb40l2kslmy5lr78j30h74d1mbpa6bxv-mcelog-159/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/cb40l2kslmy5lr78j30h74d1mbpa6bxv-mcelog-159/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/cb40l2kslmy5lr78j30h74d1mbpa6bxv-mcelog-159/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/cb40l2kslmy5lr78j30h74d1mbpa6bxv-mcelog-159/etc/mcelog/page-error-pre-sync-soft-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/cb40l2kslmy5lr78j30h74d1mbpa6bxv-mcelog-159/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/cb40l2kslmy5lr78j30h74d1mbpa6bxv-mcelog-159...
moving /nix/store/cb40l2kslmy5lr78j30h74d1mbpa6bxv-mcelog-159/sbin/* to /nix/store/cb40l2kslmy5lr78j30h74d1mbpa6bxv-mcelog-159/bin
/nix/store/cb40l2kslmy5lr78j30h74d1mbpa6bxv-mcelog-159
```
