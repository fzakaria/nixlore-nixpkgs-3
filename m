From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi should include MySQL as BuildInput
Date: Wed, 04 Feb 2015 13:12:24 +0000
Message-ID: <1053.c72851725@nixpkgs.nixlore.dev>
In-Reply-To: <1053@nixpkgs.nixlore.dev>
References: <1053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1053#issuecomment-72851725
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thorhop KF5Akonadi refers to the KF5 port of Akonadi, which I have not yet put in Nixpkgs because it is neither stable nor required. Please try adding `pkgs.kde4.akonadi`, `pkgs.mysql`, and `pkgs.kdeApps.kdepim-runtime` to `environment.systemPackages` and report whether the issue persists or not. If the issue does persist, please specify exactly which command triggers the issue, so that I can reproduce.
