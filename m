From: "moesasji" <moesasji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-session: fix lock screen not working with light-locker
Date: Wed, 09 Aug 2017 08:33:36 +0000
Message-ID: <28004.c321190673@nixpkgs.nixlore.dev>
In-Reply-To: <28004@nixpkgs.nixlore.dev>
References: <28004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28004#issuecomment-321190673
X-GitHub-Login: moesasji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarelit Your screenlocker approach in xfce.nix didn't work for me and I anyway wanted lightdm + light-locker as that way I don't need people to type a password twice. This I did  by adding both lightlocker and lightdm to the environment packages in addition to enabling lightdm as display manager.

btw) I also find customizing xfce the way I normally do for Slackware way to confusing and the manual section on xfce isn't helping. Setting up xfce user-switching is a two line edit in Slackware....still not figured out how to get that working in NixOS. :-(
