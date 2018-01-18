From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: import encrypted datasets by default for zfsUnstable
Date: Thu, 18 Jan 2018 10:35:26 +0000
Message-ID: <29426.c358606464@nixpkgs.nixlore.dev>
In-Reply-To: <29426@nixpkgs.nixlore.dev>
References: <29426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29426#issuecomment-358606464
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there is no bootloader supporting zfs encryption to my knowledge, so an UEFI partition is required. No, I don't have any plans to backport this, because:

- There is still not stable zfs version supporting this version
- There is also an ongoing pull request for zfs, that will change the disk format: https://github.com/zfsonlinux/zfs/pull/6864
