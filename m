From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: remove 6.5.5 and 6.6.0
Date: Thu, 21 Sep 2017 23:18:14 +0000
Message-ID: <29650.c331307463@nixpkgs.nixlore.dev>
In-Reply-To: <29650@nixpkgs.nixlore.dev>
References: <29650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29650#issuecomment-331307463
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also for context, IRC logs:

> 2017-09-03 13:12:05     disasm  viric: was trying to switch to opencascade 7.2.0 to see if it would fix failures, but that tarball is in a private drupal requiring authentication (free registration). Any suggestions at how I could obtain the binary from nix build process? Pinging you since you're the maintainer.                           
> 2017-09-03 14:38:12     viric   disasm: Hm I don't know. Maybe you are supposed to download it with nix-prefetch-url ?                                                    
> 2017-09-03 14:38:16     viric   disasm: or similar.                                  
> 2017-09-03 14:38:26     viric   disasm: I use OCE these days                         
> 2017-09-03 14:41:26     disasm  viric: ooh, should we just replace it with that?     
> 2017-09-03 14:42:20     viric   disasm: isn't there also oce?                                        
> 2017-09-03 14:43:48     disasm  viric: ah, yes there is an oce package already.      
>
