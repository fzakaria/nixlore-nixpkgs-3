From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-unwrapped is wrapped?
Date: Thu, 29 Mar 2018 10:51:22 +0000
Message-ID: <38027.c377198238@nixpkgs.nixlore.dev>
In-Reply-To: <38027@nixpkgs.nixlore.dev>
References: <38027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38027#issuecomment-377198238
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-shell does what stdenv does. I guess you could use -I to use an expression that imports nixpkgs and replaces stdenv with stdenvNoCC post-factum.
