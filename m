From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java version shipped with android studio not runnable
Date: Thu, 08 Aug 2019 05:49:47 +0000
Message-ID: <66293.c519374990@nixpkgs.nixlore.dev>
In-Reply-To: <66293@nixpkgs.nixlore.dev>
References: <66293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66293#issuecomment-519374990
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for your answer. Just for my understanding: how can I enter such a FHS environment? I thought when I am running `nix-shell` I am already in this environment.

> My suggestion is to try with a fresh android-studio config (eg .Android-Studio*) and clean env and probably a dummy project and see if it still fails. 

I will try that and report back.

> Also, those reproduction steps are nice, however not exactly reproducible because "with import {}" depends on your system configuration, it would be better to provide a fixed revision of that, or just use/mention the latest 19.03 or whichever channel.

I am sorry for this, I thought with the root channel Informtaion: `nixos-19.09pre188002.e275a6c2f38`, this would be the case.
