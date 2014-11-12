From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: add extraConfig option
Date: Wed, 12 Nov 2014 13:53:28 +0000
Message-ID: <4957.c62720248@nixpkgs.nixlore.dev>
In-Reply-To: <4957@nixpkgs.nixlore.dev>
References: <4957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4957#issuecomment-62720248
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, OK, the description implies that the content of this option is the whole xorg.conf .
`The contents of the configuration file of the X server`

I tested `config` to add a another InputClass. Works.

Will close this PR.
