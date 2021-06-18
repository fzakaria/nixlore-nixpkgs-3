From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certain paths don't link if multi outputs are used
Date: Fri, 18 Jun 2021 18:47:12 +0000
Message-ID: <65325.c864216264@nixpkgs.nixlore.dev>
In-Reply-To: <65325@nixpkgs.nixlore.dev>
References: <65325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65325#issuecomment-864216264
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bdesham `nix profile` is available if you use `nixUnstable`. I have a vague memory that you use Darwin? I don't know how to switch to `nixUnstable` on Darwin, possibly possible via home-manager, but on NixOS there is:

https://nixos.org/manual/nixos/unstable/options.html#opt-nix.package .
