From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-boot-builder.py: add support for profiles
Date: Sat, 03 Jun 2017 09:08:41 +0000
Message-ID: <26318.c305962669@nixpkgs.nixlore.dev>
In-Reply-To: <26318@nixpkgs.nixlore.dev>
References: <26318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26318#issuecomment-305962669
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently fails to build, when I give no profile argument to nixos-rebuild switch:

Ohh, I should have checked the case that no profile exists. My bad, I will update the PR but will only have time earliest on Monday to do so.
