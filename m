From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtcreator unusable
Date: Sat, 17 Feb 2018 11:49:32 +0000
Message-ID: <17057.c366436121@nixpkgs.nixlore.dev>
In-Reply-To: <17057@nixpkgs.nixlore.dev>
References: <17057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17057#issuecomment-366436121
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce the OP issues. I'm able to build example Qt Widgets projects in qtcreator with ```nix-shell -p qt5Full -p qtcreator --run qtcreator```. (And if it finds no Qt Kits, ```rm -rf ~/.config/QtProject*``` and start again.)
