From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.virtualbox is failing to build
Date: Wed, 20 Feb 2019 22:00:06 +0000
Message-ID: <55774.c465772077@nixpkgs.nixlore.dev>
In-Reply-To: <55774@nixpkgs.nixlore.dev>
References: <55774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55774#issuecomment-465772077
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit virtualbox 6 seems to be problematic, see #53120.

can you try if Virtualbox 5.2.26 works with `linuxPackages_latest`?
