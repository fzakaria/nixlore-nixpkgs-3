From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Sat, 10 Feb 2018 16:52:16 +0000
Message-ID: <22357.c364671093@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-364671093
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bigger breakages I can see ATM (some might only appear with updated master):
- [x] subversion
- [x] openssh &ndash; update conflicting with the huge openssl-1.1 patch
