From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: write config to additional config file
Date: Sun, 30 Jun 2019 14:25:17 +0000
Message-ID: <63900.c507040628@nixpkgs.nixlore.dev>
In-Reply-To: <63900@nixpkgs.nixlore.dev>
References: <63900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63900#issuecomment-507040628
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I don't understand is whether existing nextcloud installations will migrate smoothly to your system, or whether there is manual work to be done.

I already deployed the change onto my system and I didn't encounter any issues. Actually this simply persists stuff like database configuration in an additional configuration file to ensure that it's actually possible to change this after the first install.
