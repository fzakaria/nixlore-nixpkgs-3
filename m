From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_5: fix crash when using file chooser dialog
Date: Thu, 18 Jul 2019 19:24:01 +0000
Message-ID: <65036.c512952923@nixpkgs.nixlore.dev>
In-Reply-To: <65036@nixpkgs.nixlore.dev>
References: <65036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65036#issuecomment-512952923
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I've installed it locally using
` nix-env -I mypkgs=/home/sarunas/src/nixpkgs/ -i -f '<mypkgs>' 'electron-5.0.0'   `

and then tested using a cloned version of https://github.com/jgraph/drawio-desktop
(two runs of npm install after cloning - root of the repo and the submodule - maybe just running in submodule would be enough?)

running then is `electron drawio/src/main/webapp/   `

conveniently it has an open file dialog on the main screen to load a diagram
