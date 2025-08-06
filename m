From: "TheRedstoneDEV-DE" <TheRedstoneDEV-DE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Wed, 06 Aug 2025 14:04:13 +0000
Message-ID: <81815.c3160319432@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-3160319432
X-GitHub-Login: TheRedstoneDEV-DE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> great news: [@TheRedstoneDEV-DE](https://github.com/TheRedstoneDEV-DE) nix-nixified tutka here: https://github.com/TheRedstoneDEV-DE/tutka-qt6

Hi,
I've also already got a `package.nix` for tutka-qt6 (my fork) right here: [nix-overrides/pkgs/tutka-qt6](https://github.com/TheRedstoneDEV-DE/nix-overrides/blob/main/pkgs/tutka-qt6/package.nix)
There still might be something wrong or missing in it, since I just set it up for me personally. 

I'd be happy to submit/maintain the tutka package in nixpkgs. I plan on submitting my changes in that fork to upstream, so we wouldn't need to add a second package just for qt6 support. 
The only question that I have now is: *"Should I create a `package.nix` for the current upstream right now and submit it to nixpkgs or should I only start submitting it to nixpkgs once my changes have been accepted?"*
I'm just a bit unsure since my last contribution to nixpkgs took quite a while (6 months) and I don't want to waste (a reviewers) time with a PR I'd have to change once upstream changes got approved (In case they get approved earlier than the nixpkg).
