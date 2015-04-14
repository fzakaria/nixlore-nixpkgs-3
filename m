From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Tue, 14 Apr 2015 11:17:55 +0000
Message-ID: <7272.c92774453@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-92774453
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman: Ah, i'm doing [something similar](https://github.com/openlab-aux/vuizvui) to what you're doing here and if it comes to Hydra, I'm directly importing the module from the source derivation [like this](https://github.com/headcounter/deployment/blob/fdcdc53db96b32cac2975fa20ffbd4bf8590c19e/hydra.nix).
