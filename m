From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers break if you have password file on a non-root partition
Date: Sun, 16 Nov 2014 21:13:50 +0000
Message-ID: <4990.c63239688@nixpkgs.nixlore.dev>
In-Reply-To: <4990@nixpkgs.nixlore.dev>
References: <4990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4990#issuecomment-63239688
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh,  thanks,  I didn't know about this. I'll close this, sorry for disturbance. 

16 ноября 2014 г. 23:55:38 GMT+03:00, Eelco Dolstra notifications@github.com пишет:

> In this case `/home` should have the attribute `neededForBoot = true`
> to ensure it's mounted before the activation script runs.
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/4990#issuecomment-63238644

## 

Nikolay.
