From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Mon, 02 Mar 2015 10:15:52 +0000
Message-ID: <4678.c76687135@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-76687135
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand this all correctly, this PR is already superior in all respects to what we have in master, right? If that's so, let's merge to master (finally!); we can continue improving on top of that. (Also I'm not sure about backporting to 14.12.)

~~As for unetbootin and other ways, it seems we should deprecate them in favor of `dd`.~~ The only stumbling blocks I can anticipate: people without root access and perhaps Windows.
