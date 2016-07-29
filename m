From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Network Manager
Date: Fri, 29 Jul 2016 22:54:35 +0000
Message-ID: <13273.c236313528@nixpkgs.nixlore.dev>
In-Reply-To: <13273@nixpkgs.nixlore.dev>
References: <13273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13273#issuecomment-236313528
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that [there is already currently documentation on NetworkManager in the manual](https://github.com/NixOS/nixpkgs/blob/02e9e67fd4d48ca5d6d358e94ad834f38b0af6f7/nixos/doc/manual/configuration/network-manager.xml), so we should decide what's worth migrating from that wiki page. 

My suggestions for migration are: 
- mention nmcli and nmtui, but do not provide command examples
- mention gtk and kde applets

I'm happy to provide a PR of the above!
