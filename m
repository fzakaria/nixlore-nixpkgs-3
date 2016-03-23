From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Recommend writing the image with dd
Date: Wed, 23 Mar 2016 06:52:36 +0000
Message-ID: <14139.c200211654@nixpkgs.nixlore.dev>
In-Reply-To: <14139@nixpkgs.nixlore.dev>
References: <14139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14139#issuecomment-200211654
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think our unetbootin support lessened somehow, as it won't boot for me anymore on the HW combination it used to. (I tested previously around the time we were adding dd support.)

Still, the unetbootin style has one advantage: you can still use the drive to store other files. I find that especially convenient for a stick one carries all the time or if you want to install without erasing what you had on the stick already.
