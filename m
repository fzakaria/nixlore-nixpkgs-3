From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Thu, 22 Sep 2016 22:11:12 +0000
Message-ID: <18842.c249043141@nixpkgs.nixlore.dev>
In-Reply-To: <18842@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#issuecomment-249043141
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I guess I'll fix it here then. The nftables module isn't intended to replace the firewall, but it is incompatible with the firewall. nftables itself is probably a little too early to go all out on, but it's nice to have for now as a module with some examples.
