From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.browserpass: Do not touch `nixpkgs.config`
Date: Sat, 10 Aug 2019 18:02:11 +0000
Message-ID: <66448.c520168588@nixpkgs.nixlore.dev>
In-Reply-To: <66448@nixpkgs.nixlore.dev>
References: <66448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66448#issuecomment-520168588
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh ty @Infinisil. I assumed something like that but couldn't find the corresponding source code. Currently I just set `enableBrowserpass` by myself in configuration.nix.
Looking at the code, I don't see the bug at the first glance, can you fix this?
