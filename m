From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloop: add blp linking to bloop
Date: Wed, 25 Mar 2020 21:41:50 +0000
Message-ID: <83361.c604102978@nixpkgs.nixlore.dev>
In-Reply-To: <83361@nixpkgs.nixlore.dev>
References: <83361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83361#issuecomment-604102978
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the weird thing here is that bloop, when using the default install method, does not seem to create a blp executable file.

❯ tree .bloop                                                                                                                                                                                                                                                                  ~
.bloop
├── bash
│   └── bloop
├── bloop
├── blp-coursier
├── blp-server
├── fish
│   └── bloop.fish
├── systemd
│   └── bloop.service
├── xdg
│   ├── bloop.desktop
│   └── bloop.png
└── zsh
    └── _bloop

It is probably not a big deal add a symlink. I'll just look try to look into where IntelliJ gets this path first.
