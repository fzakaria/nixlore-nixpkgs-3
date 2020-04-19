From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ACME test cleanups
Date: Sun, 19 Apr 2020 22:15:22 +0000
Message-ID: <85503.c616233878@nixpkgs.nixlore.dev>
In-Reply-To: <85503@nixpkgs.nixlore.dev>
References: <85503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85503#issuecomment-616233878
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy I tried to `git cherry-pick -x 6285d5eabda26d0e696a328bcc9b8bf33dea1b3a e6d5e83cf10f8d6d900c53f8b29399e3619434c7 352e30df8a38b1b673c19de817fedca7d3d95d71 d0f04c1623ae74f256ff5ced77ac78c7fe3b6abc 695fd78ac45763b02ae4c68abda28974bb72c96b 21f183a3fe4eddbbb418cc1ee37a9f86526f675a`, but this seems to not apply cleanly. Maybe we missed another patch that landed in master?

Could you open a backport PR against 20.03 instead?
