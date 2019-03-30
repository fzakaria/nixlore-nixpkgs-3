From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use own yarn2nix
Date: Sat, 30 Mar 2019 23:09:31 +0000
Message-ID: <58597.c478297318@nixpkgs.nixlore.dev>
In-Reply-To: <58597@nixpkgs.nixlore.dev>
References: <58597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58597#issuecomment-478297318
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think vendoring moretea/yarn2nix this is the right approach.

Can't you just use https://github.com/Profpatsch/yarn2nix and the required dependencies in a nix expression?

I guess @Profpatsch will gladly help in case you encounter issues with using that :-)
