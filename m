From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt511: 5.11.1 -> 5.11.3, qt56 & qt59 security fixes
Date: Thu, 31 Jan 2019 13:18:14 +0000
Message-ID: <54986.c459340594@nixpkgs.nixlore.dev>
In-Reply-To: <54986@nixpkgs.nixlore.dev>
References: <54986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54986#issuecomment-459340594
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When rebuilding all the changes only the following two are failing:

- libsForQt511.kpmcore https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.libsForQt511.kpmcore.x86_64-linux
- libsForQt511.qtwebkit-plugins https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.libsForQt511.qtwebkit-plugins.x86_64-linux

Both of them seem to be failing for some time now.
