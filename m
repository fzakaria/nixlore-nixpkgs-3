From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bonded network not working on Packet.net
Date: Wed, 15 Dec 2021 11:59:17 +0000
Message-ID: <69360.c994722105@nixpkgs.nixlore.dev>
In-Reply-To: <69360@nixpkgs.nixlore.dev>
References: <69360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69360#issuecomment-994722105
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened an RFE over at https://github.com/systemd/systemd/issues/21783 to get back the old mac address generation mechanism for bond interfaces, so this can be solved in a generic fashion, without having to hardcode the mac addresses.
