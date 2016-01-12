From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler_HEAD: hash problems due to #8567
Date: Tue, 12 Jan 2016 21:10:01 +0000
Message-ID: <9005.c171055218@nixpkgs.nixlore.dev>
In-Reply-To: <9005@nixpkgs.nixlore.dev>
References: <9005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9005#issuecomment-171055218
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a small `config.nix` that overrides `bundlerEnv` to use bundler from the gem. It works for bundix at least, will test with some more complicated Gemfiles next.

For info on how to use the `config.nix`, please see https://nixos.org/wiki/Nix_Modifying_Packages#Overriding_Existing_Packages

https://gist.github.com/manveru/f782ed4f1958e24720c8
