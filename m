From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion after updating to 17.03
Date: Tue, 04 Jul 2017 23:07:11 +0000
Message-ID: <24170.c312965022@nixpkgs.nixlore.dev>
In-Reply-To: <24170@nixpkgs.nixlore.dev>
References: <24170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24170#issuecomment-312965022
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, you can now just use 
```
nixpkgs.config.platform = lib.systems.platforms.raspberrypi2;
```
I'll see if I can update the wiki.
