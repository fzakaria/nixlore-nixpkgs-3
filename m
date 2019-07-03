From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ycmd: build with python3
Date: Wed, 03 Jul 2019 07:45:36 +0000
Message-ID: <64219.c507980583@nixpkgs.nixlore.dev>
In-Reply-To: <64219@nixpkgs.nixlore.dev>
References: <64219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64219#issuecomment-507980583
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll also need to change this line to use `python3` instead of `python`: 
https://github.com/NixOS/nixpkgs/blob/01e07b19967547d93e6ce2008366bc011ae0e358/pkgs/misc/vim-plugins/overrides.nix#L420
