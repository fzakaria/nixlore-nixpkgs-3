From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-nspawn can not start nixos-on-nixos
Date: Wed, 16 May 2018 05:30:51 +0000
Message-ID: <40367.c389399212@nixpkgs.nixlore.dev>
In-Reply-To: <40367@nixpkgs.nixlore.dev>
References: <40367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40367#issuecomment-389399212
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we have a systemd fork without those paths:

https://github.com/NixOS/systemd/blob/nixos-v230/src/nspawn/nspawn.c
