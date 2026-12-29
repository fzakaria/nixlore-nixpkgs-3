From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 3.4.3 -> 4.0.0
Date: Tue, 29 Dec 2026 12:37:02 +0000
Message-ID: <603364.c8185697033@nixpkgs.nixlore.dev>
In-Reply-To: <603364@nixpkgs.nixlore.dev>
References: <603364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364#issuecomment-8185697033
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PinguDEV-original as we did with v2 -> v3, there are no plans to backport this major upgrade (it's a breaking change). If high/critical security issues arise, we will either mark the package as vulnerable, or backport a patch if possible.

If you want to use Immich v4, I recommend using the package **AND module** from `nixos-unstable`. You can use `nixos-26.11` for your system, and `nixos-unstable` just for Immich. See a similar guide for home-assistant: https://wiki.nixos.org/wiki/Home_Assistant#Tracking_the_latest_release
