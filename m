From: "6AA4FD" <6AA4FD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package Request] nodePackages.textlint
Date: Mon, 14 Jan 2019 21:32:29 +0000
Message-ID: <53781.c454169385@nixpkgs.nixlore.dev>
In-Reply-To: <53781@nixpkgs.nixlore.dev>
References: <53781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53781#issuecomment-454169385
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Check here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/generate.sh) for documentation about how the nix expressions are generated, [and here](https://github.com/svanderburg/node2nix) is the repo for the tool that's actually used (though the script should install it for you with nix-shell). it looks like there's a generic tool for compiling desired node packages into nix expressions, and that's run on lists you provide, so you're probably going to want to add your entry to one of the three json files, and run the update script.
Since you're okay with trying to do it yourself, I'll leave it to you, but feel free to ping me if you need some help.
