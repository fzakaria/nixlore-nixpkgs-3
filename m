From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Wed, 03 Oct 2018 08:32:11 +0000
Message-ID: <47697.c426554447@nixpkgs.nixlore.dev>
In-Reply-To: <47697@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#issuecomment-426554447
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I like about unetbootin: if you have a large flash, you can have it as **both** bootable and a storage for random files. (With `dd` the drive gets read-only.)  ... but yes, I also noticed unetbootin is less reliable and can't start memcheck.
