From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-stable segfaults on image upload
Date: Sun, 17 Feb 2019 23:32:00 +0000
Message-ID: <51870.c464526587@nixpkgs.nixlore.dev>
In-Reply-To: <51870@nixpkgs.nixlore.dev>
References: <51870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51870#issuecomment-464526587
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@memberbetty upstream fixed this in glib 2.58.3.

nixpkgs master currently still is at 2.58.2, but the patch fixing that bug was applied in 462a6d32501b204944a9ef3f04a6d28f28c36cbc (from Jan 9)

nixpkgs 18.09 is at 2.56.0, the bug mentions it was introduced in 2.58.2.

Can you try if you can reproduce it on nixos-unstable?
