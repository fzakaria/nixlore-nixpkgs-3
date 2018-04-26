From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS dataset with specified non-legacy mount point does not automount
Date: Thu, 26 Apr 2018 12:45:17 +0000
Message-ID: <27183.c384627949@nixpkgs.nixlore.dev>
In-Reply-To: <27183@nixpkgs.nixlore.dev>
References: <27183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27183#issuecomment-384627949
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zfsonlinux has implemented a systemd generator now in zfs master: https://github.com/zfsonlinux/zfs/pull/7329
 It is not yet integrated into nixos.
