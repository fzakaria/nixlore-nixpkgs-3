From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.10 -> 4.7.12 [18.09]
Date: Sun, 24 Feb 2019 07:09:48 +0000
Message-ID: <55893.c466740831@nixpkgs.nixlore.dev>
In-Reply-To: <55893@nixpkgs.nixlore.dev>
References: <55893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55893#issuecomment-466740831
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `sambaFull` build:
> The MIT Kerberos build of Samba as an AD DC is experimental. Therefore --with-system-mitkrb5 requires either --with-experimental-mit-ad-dc or --without-ad-dc
