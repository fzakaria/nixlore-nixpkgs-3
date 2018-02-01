From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Headphone audio doesn't work anymore
Date: Thu, 01 Feb 2018 11:45:23 +0000
Message-ID: <34460.c362241703@nixpkgs.nixlore.dev>
In-Reply-To: <34460@nixpkgs.nixlore.dev>
References: <34460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34460#issuecomment-362241703
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With help of @cillianderoiste and comments in https://bugs.launchpad.net/ubuntu/+source/alsa-driver/+bug/1575078 I was able to fix it with a suspend (actually hibernate).

*One fixes windows with a reboot*
*One fixes linux with suspend*

WE ARE SO AGILE
