From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_compat: fix tests and re-enable
Date: Fri, 06 Mar 2020 19:21:54 +0000
Message-ID: <81904.c595921196@nixpkgs.nixlore.dev>
In-Reply-To: <81904@nixpkgs.nixlore.dev>
References: <81904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81904#issuecomment-595921196
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat. WFM linux non-nixos x86_64 & macos 10.14. But would you be able to apply the patch only in cases it's needed? i.e. when django > 2.0. I'm sure we have some users that override the package with a pre-2.0 django.
