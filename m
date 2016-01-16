From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Improvements for Erlang support in Nix
Date: Sat, 16 Jan 2016 13:51:08 +0000
Message-ID: <12409.c172208306@nixpkgs.nixlore.dev>
In-Reply-To: <12409@nixpkgs.nixlore.dev>
References: <12409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12409#issuecomment-172208306
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Current it does not support this. At the moment it supports only `nix-shell`. The way it could work is to extend `ERL_LIBS` env variable when a package is installed with nix-env, but I do not know yet how to do it. If you know how to do it, I'd love to know :)
