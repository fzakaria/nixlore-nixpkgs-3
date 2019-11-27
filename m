From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bonded network not working on Packet.net
Date: Wed, 27 Nov 2019 10:55:56 +0000
Message-ID: <69360.c559037751@nixpkgs.nixlore.dev>
In-Reply-To: <69360@nixpkgs.nixlore.dev>
References: <69360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69360#issuecomment-559037751
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving a note to future myself.

Ubuntu 19.10 uses https://netplan.io .  a YAML DSL on top of networkd.  Unfortunately it has no control around setting mac addresses for bond devices from first glance, so people who are going to run Ubuntu 19.10 with a bonded network are going to run into similar issues.
