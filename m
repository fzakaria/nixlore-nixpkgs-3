From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Install NixOS as OpenVZ guest
Date: Mon, 06 Mar 2017 12:39:09 +0000
Message-ID: <13308.c284385214@nixpkgs.nixlore.dev>
In-Reply-To: <13308@nixpkgs.nixlore.dev>
References: <13308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13308#issuecomment-284385214
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to make most of the stuff working using external network configuration (combination of vzctl distro scripts / systemd unit).

https://github.com/vpsfreecz/build-vpsfree-templates/blob/master/files/configuration.nix
https://github.com/vpsfreecz/vzctl/commit/870116d16abd201ce4fc2fcf7f1a23cc098211bd

To get vzctl exec working it also needs altering PATH, see

https://github.com/vpsfreecz/vzctl/commit/a4e9efee9826f78e9c94fb23df42ebaa4450d4c2
