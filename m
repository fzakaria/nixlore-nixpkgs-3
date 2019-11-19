From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeoffice: 971 -> 973
Date: Tue, 19 Nov 2019 19:32:02 +0000
Message-ID: <73704.c555672266@nixpkgs.nixlore.dev>
In-Reply-To: <73704@nixpkgs.nixlore.dev>
References: <73704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73704#issuecomment-555672266
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Something in the icons seems to have changed, so the bash scripting that copies and links them around needs some adjustments. Minor :).
> 
> @danieldk Can you provide a fix for that?

As I mentioned, I don't think it the bash scripts, the 96x96 program icons do not seem to be in the upstream tarball. I am not sure how we could fix that, except for reporting this to SoftMaker.

Since there are still a lot of other icon sizes (32, 48, 64, 72, 128, 256, 512, 512), I guess one solution would be to not include the 96x96 application icons, what do you think?
