From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Thu, 30 Apr 2020 15:49:19 +0000
Message-ID: <86212.c621939030@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-621939030
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hashes can be written in multiple formats, but that's not an issue in here.
Indeed, I was just trying to understand how SRI hashes were implemented :).

So, I have tried few commits down to release 19.03 (Where I didn't had any problems) to try mesa 20 & 19 down to 18.3.4. Unfortunately, I have the same issue independently of the version of mesa I'm using.

I also tried a few kernel options described in https://wiki.archlinux.org/index.php/ATI#Driver_options such as `TearFree` or tried to use `exa` instead of `glamor` without any success.
