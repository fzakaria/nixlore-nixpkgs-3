From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse not configurable on plasma 5.13
Date: Mon, 02 Jul 2018 12:44:35 +0000
Message-ID: <42548.c401792243@nixpkgs.nixlore.dev>
In-Reply-To: <42548@nixpkgs.nixlore.dev>
References: <42548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42548#issuecomment-401792243
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what so weird - apart from some minor hardware changes, those machines are otherwise built using the same ```configuration.nix```. Maybe there is a stray config file somewhere that makes it load the wrong file?
