From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List of all supported video drivers?
Date: Tue, 20 Mar 2018 09:13:32 +0000
Message-ID: <24801.c374525770@nixpkgs.nixlore.dev>
In-Reply-To: <24801@nixpkgs.nixlore.dev>
References: <24801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24801#issuecomment-374525770
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat  I assume there should be a tool, that lists the available drivers.
  
As of switching, does nixos implement providers for standard things? Like there is a EDITOR variable, but I mean selector mechanism similar to "alternatives" on debian. 
It should provide three functions:
- automatically register and unregister the available paths once they are installed or uninstalled
- allow to manually register/unregister paths for regular users
- allow to change the order manually for regular users and root (globally)

I this is possible to achieve with symlinking..
