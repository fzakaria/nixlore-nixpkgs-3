From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bluetooth: don't install obex tools by default
Date: Fri, 21 Jun 2019 11:37:39 +0000
Message-ID: <63607.c504394845@nixpkgs.nixlore.dev>
In-Reply-To: <63607@nixpkgs.nixlore.dev>
References: <63607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63607#issuecomment-504394845
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BlueZ still has `obexd` so this is more accurately removing the `OpenOBEX` related things.
