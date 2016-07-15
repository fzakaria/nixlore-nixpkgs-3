From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins package breaks nix-shell
Date: Fri, 15 Jul 2016 14:16:23 +0000
Message-ID: <14137.c232962468@nixpkgs.nixlore.dev>
In-Reply-To: <14137@nixpkgs.nixlore.dev>
References: <14137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14137#issuecomment-232962468
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copied from commit comment:

> hm, tomcat expects .war files to be placed in `$out/webapps/`
> 
> https://github.com/NixOS/nixpkgs/blob/a04a727/nixos/modules/services/web-servers/tomcat.nix#L248
> 
> just a consistency note
