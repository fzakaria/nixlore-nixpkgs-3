From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e2fsprogs 1.45.2 transient failures
Date: Sat, 04 Jan 2020 00:58:36 +0000
Message-ID: <65471.c570742017@nixpkgs.nixlore.dev>
In-Reply-To: <65471@nixpkgs.nixlore.dev>
References: <65471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65471#issuecomment-570742017
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've just had it too. My /tmp dir was F2FS on one machine, TMPFS (over BTRFS) on another, then I loop mounted an EXT4 file onto the former and tried it again and now it works fine.
