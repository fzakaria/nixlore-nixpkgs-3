From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: add standard paths for compilers
Date: Wed, 16 Mar 2016 07:42:35 +0000
Message-ID: <13938.c197198930@nixpkgs.nixlore.dev>
In-Reply-To: <13938@nixpkgs.nixlore.dev>
References: <13938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13938#issuecomment-197198930
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added these two environment variables to my build environment and it seems to be working, the precheck of openwrt is successful.
I'm not sure how to use buildFHSUserEnv with a custom nixpkgs, so I don't know how I can check this pull request with nix-shell.
