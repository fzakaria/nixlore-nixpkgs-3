From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] squashfsTools: 4.4dev_20180612 -> 4.4
Date: Mon, 09 Sep 2019 07:05:03 +0000
Message-ID: <68275.c529328310@nixpkgs.nixlore.dev>
In-Reply-To: <68275@nixpkgs.nixlore.dev>
References: <68275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68275#issuecomment-529328310
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re darwin support: macos 10.13 is unhappy

Thanks for checking! That include was indeed part of an conflict and I wasn’t sure on which side of the `#ifdef` it should go. Thanks for the pointer too, I will try and fix this.

> I can confirm that the 4k-padding patch still works as amended.

Thanks for checking!
