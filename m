From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: use upstream unit
Date: Sun, 08 Jul 2018 14:38:57 +0000
Message-ID: <43222.c403292180@nixpkgs.nixlore.dev>
In-Reply-To: <43222@nixpkgs.nixlore.dev>
References: <43222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43222#issuecomment-403292180
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still seeing the following error in the journal:

> nixos udisksd[955]: Failed to load config files: Failed to get contents of the config dir (/etc/libblockdev/conf.d/)Error opening directory “/etc/libblockdev/conf.d/”: No such file or directory. Using the built-in config
