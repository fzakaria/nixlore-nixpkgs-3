From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA/Xorg segfaults with hardened profile
Date: Thu, 30 May 2019 20:21:56 +0000
Message-ID: <61489.c497472051@nixpkgs.nixlore.dev>
In-Reply-To: <61489@nixpkgs.nixlore.dev>
References: <61489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61489#issuecomment-497472051
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin do you think those are fixable in a maintainable way? I'm not too concerned about Nix or proprietary gfx drivers not working, but if things like ssh, httpd &c break, then enabling this by default may be too much.
