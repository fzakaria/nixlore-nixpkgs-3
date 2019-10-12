From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: do not lock up with plymouth
Date: Sat, 12 Oct 2019 22:49:47 +0000
Message-ID: <71061.c541367559@nixpkgs.nixlore.dev>
In-Reply-To: <71061@nixpkgs.nixlore.dev>
References: <71061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71061#issuecomment-541367559
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably never happens because `plymouth --ping` doesn't work https://github.com/canonical/lightdm/blob/95e48f409295bc3ff9dbf3d1affd0fcd7a6d1698/src/seat-local.c#L119
