From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Sun, 02 Mar 2014 07:59:35 +0000
Message-ID: <1187.c36448664@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-36448664
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a backup in mind: use the slower grsec stuff for building everywhere. Pushed to the same branch https://github.com/vcunat/nixpkgs/commits/p/1187 and squashed for readability (refactored the change and fixed a bug in it, too).

I guess grsec kernels might also have problems with other packages providing libGL (nvidia and catalyst binary drivers), but almost nothing depends on these... they're just linked from /run/opengl-drivers*.
