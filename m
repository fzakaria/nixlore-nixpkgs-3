From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Wed, 03 Jun 2020 13:31:45 +0000
Message-ID: <76542.c638198896@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-638198896
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zhenyavinogradov thanks, I missed that case :o I've opened #89407 to fix this.

Note to self: I should also try to add a test case for empty hostnames (I'll do that together with the documentation improvements and read-only `fqdn` option as this is probably a bit time consuming since we should use a DHCP server as well - help is obviously welcome if someone is interested).
