From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibcLocales equivalent on OSX
Date: Wed, 25 Nov 2015 12:16:18 +0000
Message-ID: <11125.c159591027@nixpkgs.nixlore.dev>
In-Reply-To: <11125@nixpkgs.nixlore.dev>
References: <11125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11125#issuecomment-159591027
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be nice to create a locale abstraction in nixpkgs that acts as a common interface to both glibc and Darwin locale (and perhaps others in future).
