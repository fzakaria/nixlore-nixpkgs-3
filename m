From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible x-updates regression
Date: Mon, 04 Aug 2014 10:26:43 +0000
Message-ID: <3453.c51043624@nixpkgs.nixlore.dev>
In-Reply-To: <3453@nixpkgs.nixlore.dev>
References: <3453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3453#issuecomment-51043624
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. However, I can't see the image.

Truly, there was a drop of `--sysconfdir=/etc` from fontconfig. Most likely due to remains of attempted fontconfig update (I don't remember any reason for dropping it).
