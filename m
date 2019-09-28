From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Removes zfs from only the "new_kernel" installer variants
Date: Sat, 28 Sep 2019 12:29:36 +0000
Message-ID: <59863.r294635037@nixpkgs.nixlore.dev>
In-Reply-To: <59863@nixpkgs.nixlore.dev>
References: <59863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863#pullrequestreview-294635037
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If we remove zfs on these images we should either remove it from all install mediums or not at all since this is an invisible difference only waiting for users to trip on it and start getting confused.

Another option would be to always use the latest Linux kernel compatible to zfs.
