From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua-modules/generated: regen for formatting, luv -> 1.28
Date: Tue, 04 Jun 2019 07:35:25 +0000
Message-ID: <61561.c498557626@nixpkgs.nixlore.dev>
In-Reply-To: <61561@nixpkgs.nixlore.dev>
References: <61561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61561#issuecomment-498557626
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I am doing some update on the lua infrastructure: I have fixed all (?) indentation issues in luarocks-nix and added some fixes that allow to generate packages for more luarock packages.
The only blocking item for me to upstream this is the luv update. 
I wanted to know if you had tried the things in my previous posts ? otherwise I will merge this.
