From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Staging next
Date: Sun, 26 Aug 2018 10:26:08 +0000
Message-ID: <45643.c416028393@nixpkgs.nixlore.dev>
In-Reply-To: <45643@nixpkgs.nixlore.dev>
References: <45643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45643#issuecomment-416028393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45643&attempt_id=e4c87809-e24b-48db-8fc7-8cbff43102e4)

Attempted: busybox, makeWrapper, strace, sudo

Partial log (click to expand)
```
these paths will be fetched (0.70 MiB download, 3.17 MiB unpacked):
  /nix/store/kqb1mmkmacysi9whzqjwqlmi3dqr5r5y-sudo-1.8.24
copying path '/nix/store/kqb1mmkmacysi9whzqjwqlmi3dqr5r5y-sudo-1.8.24' from 'https://cache.nixos.org'...
/nix/store/gldxyj6q7mgqrla7s4fzas11d0f2mvv0-busybox-1.29.2
/nix/store/z651k1yfnz6rrxqd3v724ac9zbwxzp58-hook
/nix/store/md5gwyh2k6psclbw8la6967wv95nffnz-strace-4.24
/nix/store/kqb1mmkmacysi9whzqjwqlmi3dqr5r5y-sudo-1.8.24
```
