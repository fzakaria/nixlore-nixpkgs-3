From: "thoferon" <thoferon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: Add peers.*.publicKeyFile as an alternative to publicKey
Date: Wed, 06 May 2020 06:52:34 +0000
Message-ID: <60339.c624474498@nixpkgs.nixlore.dev>
In-Reply-To: <60339@nixpkgs.nixlore.dev>
References: <60339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60339#issuecomment-624474498
X-GitHub-Login: thoferon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't work if you set e.g. `publicKeyFile = ./path/to/public-key`. The initial error can be fixed with

Is it really an issue? This option's purpose is to be used when the user doesn't have the public key at build time. If the user does, they can use `publicKey` instead.
