From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhparams: Introduce a 'stateful' option
Date: Mon, 07 May 2018 03:08:54 +0000
Message-ID: <39526.c386945498@nixpkgs.nixlore.dev>
In-Reply-To: <39526@nixpkgs.nixlore.dev>
References: <39526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39526#issuecomment-386945498
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog, @abbradar: I've added a new option `defaultBitSize`, which can be used to set a default for all the bit sizes in the defined parameters. In addition I updated the documentation a bit to give module developers a few hints about how to use the module in other modules and a release notes entry to make users aware of this.
