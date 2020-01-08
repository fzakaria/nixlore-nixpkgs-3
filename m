From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Wed, 08 Jan 2020 21:23:01 +0000
Message-ID: <76420.c572262896@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-572262896
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gitea.nix) starts a few vms and checks network stuff, may be a little overkill. There are a few notes about tests in [the wiki](https://nixos.wiki/wiki/NixOS_Testing_library). 
I think most of nix' tests are bash scripts with assertions (I don't have much experience with these either).
