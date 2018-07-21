From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: 3.6.0 -> 3.6.1
Date: Sat, 21 Jul 2018 18:55:54 +0000
Message-ID: <43741.c406816564@nixpkgs.nixlore.dev>
In-Reply-To: <43741@nixpkgs.nixlore.dev>
References: <43741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43741#issuecomment-406816564
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I didn't test it (with musl), but it sounds OK, if our patch had worked.  https://github.com/pciutils/pciutils/commit/f15db375b85  I removed the `postPatch`; it was no-op now anyway.
