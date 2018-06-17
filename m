From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.1 -> 1.16.2
Date: Sun, 17 Jun 2018 16:10:58 +0000
Message-ID: <41963.c397889168@nixpkgs.nixlore.dev>
In-Reply-To: <41963@nixpkgs.nixlore.dev>
References: <41963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41963#issuecomment-397889168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41963&attempt_id=87d48eb5-0042-441d-850a-85a5db0bdf35)

Attempted: autofs5

Partial log (click to expand)
```
shrinking /nix/store/sx1rqrkwvhwkra1x1c66hzvjadizwrmg-autofs-5.1.4/lib/autofs/mount_changer.so
shrinking /nix/store/sx1rqrkwvhwkra1x1c66hzvjadizwrmg-autofs-5.1.4/lib/autofs/mount_bind.so
shrinking /nix/store/sx1rqrkwvhwkra1x1c66hzvjadizwrmg-autofs-5.1.4/lib/autofs/mount_ext2.so
shrinking /nix/store/sx1rqrkwvhwkra1x1c66hzvjadizwrmg-autofs-5.1.4/lib/autofs/lookup_ldap.so
shrinking /nix/store/sx1rqrkwvhwkra1x1c66hzvjadizwrmg-autofs-5.1.4/lib/autofs/lookup_sss.so
gzipping man pages under /nix/store/sx1rqrkwvhwkra1x1c66hzvjadizwrmg-autofs-5.1.4/share/man/
patching script interpreter paths in /nix/store/sx1rqrkwvhwkra1x1c66hzvjadizwrmg-autofs-5.1.4
checking for references to /build in /nix/store/sx1rqrkwvhwkra1x1c66hzvjadizwrmg-autofs-5.1.4...
moving /nix/store/sx1rqrkwvhwkra1x1c66hzvjadizwrmg-autofs-5.1.4/sbin/* to /nix/store/sx1rqrkwvhwkra1x1c66hzvjadizwrmg-autofs-5.1.4/bin
/nix/store/sx1rqrkwvhwkra1x1c66hzvjadizwrmg-autofs-5.1.4
```
