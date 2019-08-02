From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.cerbere: 0.2.4 -> 2.5.0
Date: Fri, 02 Aug 2019 21:39:28 +0000
Message-ID: <64707.c517851986@nixpkgs.nixlore.dev>
In-Reply-To: <64707@nixpkgs.nixlore.dev>
References: <64707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64707#issuecomment-517851986
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I build my system with this branch and it fixes the problem. Shutdown takes now about 2 seconds. It took very long before. I had no program open.

The test system is this: https://github.com/davidak/nixos-config/blob/master/machines/imac/configuration.nix (using systemd-boot)
