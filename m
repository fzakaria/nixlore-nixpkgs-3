From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-image: add params
Date: Sat, 22 Feb 2020 15:27:02 +0000
Message-ID: <80736.c589966515@nixpkgs.nixlore.dev>
In-Reply-To: <80736@nixpkgs.nixlore.dev>
References: <80736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80736#issuecomment-589966515
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implemented `{ usb = false; }` => `--usb off` separately in https://github.com/NixOS/nixpkgs/pull/80807.
