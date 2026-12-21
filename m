From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nixos/,}oikb: init at 0.6.0
Date: Mon, 21 Dec 2026 12:43:47 +0000
Message-ID: <570582.c7912374250@nixpkgs.nixlore.dev>
In-Reply-To: <570582@nixpkgs.nixlore.dev>
References: <570582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570582#issuecomment-7912374250
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a similar error now with:

`The option `services.oikb.daemonConfig' was accessed but has no value defined. Try setting the option`

While it's not mandatory per se, one bit of nixpkgs I enjoy is the module system guiding me towards a working config.
Doc says:
`The daemon’s yaml config file contents. Generate one with ‘oikb init’.`

Is it too complex to provide a default one or a working exemple ?
