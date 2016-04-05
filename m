From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running tinc via systemd does not seem to able to use dns
Date: Tue, 05 Apr 2016 17:52:33 +0000
Message-ID: <14433.c205918341@nixpkgs.nixlore.dev>
In-Reply-To: <14433@nixpkgs.nixlore.dev>
References: <14433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14433#issuecomment-205918341
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/triton/triton/commit/da08fa64b3900a084a12744a94e3a552260d6bc9
On Tue, Apr 5, 2016 at 7:02 AM mogorman notifications@github.com wrote:

> 5c19830
> https://github.com/NixOS/nixpkgs/commit/5c19830b77c00f87fa67121dadeb16096a6d18e2
> 
> so before there was no chroot flag being passed, so tincs default was to
> set it false. now the service is passing it and setting it to true by
> default. which is fine it adds more security just a change from 15.07 to
> 16.03, and at least currently im not sure how to enable this feature and
> still get dns correctly into the chroot.
> 
> —
> You are receiving this because you are subscribed to this thread.
> 
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/14433#issuecomment-205821564
