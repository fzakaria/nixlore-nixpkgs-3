From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: make it possible / document how to override steamrt dependencies
Date: Wed, 27 Jun 2018 14:54:29 +0000
Message-ID: <32881.c400702383@nixpkgs.nixlore.dev>
In-Reply-To: <32881@nixpkgs.nixlore.dev>
References: <32881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32881#issuecomment-400702383
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthew-piziak To start a game with steam-run I recommend using `steam-run bash` to get a shell first and then run `export LD_LIBRARY_PATH=/lib:$LD_LIBRARY_PATH` before normally executing the game's executable
