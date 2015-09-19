From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add vit
Date: Sat, 19 Sep 2015 12:08:54 +0000
Message-ID: <8653.c141659074@nixpkgs.nixlore.dev>
In-Reply-To: <8653@nixpkgs.nixlore.dev>
References: <8653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8653#issuecomment-141659074
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installation works now, but it does not find the `Curses` package when starting. I tested with `propagatedBuildInputs` as well as the pushed version, doesn't work, still.

Maybe someone can have a look? @jagajaga @rycee (Pinged you two because you are in the log for the `perl-packages.nix` file, so I assume you two are perl people! :smile: )
