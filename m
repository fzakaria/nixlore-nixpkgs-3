From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: support specifying location of public keys for ssh transport
Date: Sun, 10 Jun 2018 23:36:58 +0000
Message-ID: <4004.c396091011@nixpkgs.nixlore.dev>
In-Reply-To: <4004@nixpkgs.nixlore.dev>
References: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004#issuecomment-396091011
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is resolved now (there is `builtins.fetchGit`, [`fetch-git`](https://github.com/target/nix-fetchers/tree/master/fetch-git), and `fetchgitPrivate` that all support this).

@matthewbauer: I've opened #41814.
