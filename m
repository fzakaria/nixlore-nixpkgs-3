From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update nodejs-10_x to 10.13.0
Date: Wed, 07 Nov 2018 12:57:17 +0000
Message-ID: <49453.c436614274@nixpkgs.nixlore.dev>
In-Reply-To: <49453@nixpkgs.nixlore.dev>
References: <49453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49453#issuecomment-436614274
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... this seems to be an equal result of OfBorg CI as in the last bump of nodejs v10 (#48186). As you seem to regularly work on keeping our `nodejs` packages up-to-date, do you have an idea, why this brekas `aarch64`? It seems as 10.12 with `aarch64` builds on Hydra (although it broke the borg): https://hydra.nixos.org/job/nixpkgs/trunk/nodejs-10_x.aarch64-linux

I just compiled NodeJS 10.13 locally with sandbox enabled and it seems to work (`np{x,m}` as well), so at least we can be confident about darwin and linux on x86_64.
