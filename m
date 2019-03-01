From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: add standalone module to configure it
Date: Fri, 01 Mar 2019 12:14:26 +0000
Message-ID: <55635.c468646105@nixpkgs.nixlore.dev>
In-Reply-To: <55635@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635#issuecomment-468646105
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau any opinon ? I think this fits nix way better, like you can have a custom nvim(rc) for each nix-shell.
I haven't checked on channels:nixos-unstable but `:UpdateRemotePlugins` fails here for my user plugins, I can only get system ones registered. Is that the same on channels:nixos-unstable ? I can't remember.
