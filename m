From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycryptodome: 3.24.1 -> 4.6.0
Date: Tue, 22 Dec 2026 09:03:40 +0000
Message-ID: <588304.c7944565633@nixpkgs.nixlore.dev>
In-Reply-To: <588304@nixpkgs.nixlore.dev>
References: <588304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588304#issuecomment-7944565633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The list of breaking changes seems significant at a glance:
https://github.com/Legrandin/pycryptodome/blob/v4.6.0/Changelog.rst#breaking-changes-2

so are you sure about doing that on default pycryptodome in stable `release-26.11`?  (noone's merged the backport PR yet)
