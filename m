From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools always copies closure content to root of image
Date: Fri, 22 Feb 2019 18:10:13 +0000
Message-ID: <23966.c466491454@nixpkgs.nixlore.dev>
In-Reply-To: <23966@nixpkgs.nixlore.dev>
References: <23966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23966#issuecomment-466491454
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  For example using the wordpress package.

Actually, then that expression is incorrect. We should aim at roughly following FHS inside store paths.
