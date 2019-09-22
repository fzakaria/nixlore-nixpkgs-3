From: "DavidDudson" <DavidDudson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try zfsUnstable or set the NixOS option boot.zfs.enableUnstable.
Date: Sun, 22 Sep 2019 22:49:26 +0000
Message-ID: <69240.c533925878@nixpkgs.nixlore.dev>
In-Reply-To: <69240@nixpkgs.nixlore.dev>
References: <69240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69240#issuecomment-533925878
X-GitHub-Login: DavidDudson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the real problem.

https://github.com/zfsonlinux/zfs/issues/9332

We need patches for Linux 5.3 for zfs to work.

Apparently this is the fix, but we will need to wait for the merge.

https://github.com/zfsonlinux/zfs/pull/9161
