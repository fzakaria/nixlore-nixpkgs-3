From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't automatically login to KDE wallet
Date: Sun, 15 Sep 2019 14:40:00 +0000
Message-ID: <68316.c531570994@nixpkgs.nixlore.dev>
In-Reply-To: <68316@nixpkgs.nixlore.dev>
References: <68316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68316#issuecomment-531570994
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the failure in `createPlatformIntegration` sounds like a wrapping issue. Could you confirm that `/nix/store/93vg0zhqdgyc5qgk7qxyjiavnb673g1q-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins` exists? Unfortunately, I can't tell *which* platform integration plugin it's trying to load; I would need to see the environment in which PAM loads.
