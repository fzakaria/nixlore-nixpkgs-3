From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",
Date: Sat, 07 Mar 2015 21:54:24 +0000
Message-ID: <6698.c77712549@nixpkgs.nixlore.dev>
In-Reply-To: <6698@nixpkgs.nixlore.dev>
References: <6698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6698#issuecomment-77712549
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, having absolute references to `/usr/*` paths in your config files isn't a good thing. However, I don't know myself how gtk theme engines can be located (with nix or generally). @lethalman might know better.
