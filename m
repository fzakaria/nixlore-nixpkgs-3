From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cartopy cannot find geos library
Date: Tue, 11 Apr 2017 17:08:32 +0000
Message-ID: <24805.c293331232@nixpkgs.nixlore.dev>
In-Reply-To: <24805@nixpkgs.nixlore.dev>
References: <24805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24805#issuecomment-293331232
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/husnoo/nixpkgs/commit/ac3cae063135b1010d118b8d1dd643b422e64465

I only removed the system images from android, as not everyone has a 1 TB hdd.

I did have a few more libraries installed, I'll check later.

so I need to patch cartopy at  build time? it's that in the let.. clause above?
