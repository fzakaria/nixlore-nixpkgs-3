From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: split out perl dependencies
Date: Sat, 18 Nov 2017 08:26:54 +0000
Message-ID: <27305.c345427243@nixpkgs.nixlore.dev>
In-Reply-To: <27305@nixpkgs.nixlore.dev>
References: <27305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27305#issuecomment-345427243
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are just two packages in nixpkgs that use generic `${groff}/bin` &ndash; `man` and `ronn` (they extend `$PATH` in wrappers).  At least basic functionality of `man` seems still OK to me; for `ronn` /cc maintainer @zimbatm.
