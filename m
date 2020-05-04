From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 6.1.4 -> 6.1.6
Date: Mon, 04 May 2020 21:26:44 +0000
Message-ID: <85556.c623715745@nixpkgs.nixlore.dev>
In-Reply-To: <85556@nixpkgs.nixlore.dev>
References: <85556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85556#issuecomment-623715745
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with hardening disabled, will try with hardening enabled.. 

```
kBuild: Linking SSMStandalone                                                                      
Error! Cannot find file '/build/VirtualBox-6.1.6/out/linux.amd64/release/obj/VBoxPcBios32/pci32.obj'                                                
```
