From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: light broken because tries to use `/etc`
Date: Mon, 02 Jan 2017 00:33:13 +0000
Message-ID: <21499.c269926670@nixpkgs.nixlore.dev>
In-Reply-To: <21499@nixpkgs.nixlore.dev>
References: <21499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21499#issuecomment-269926670
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine any chance you have tried using 

`programs.light.enable = true;`

in your `configuration.nix` ?
