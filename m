From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Sat, 13 Aug 2016 20:38:04 +0000
Message-ID: <14472.c239640391@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-239640391
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my `nixos-unstable` system, both `man whatis` and `man apropos` say, respectively:

> `index`  databases  are  used during the search, and are updated by the `mandb` program.
> 
> The database searched by `apropos` is updated by the `mandb` program. 

I just don't want us to spend effort implementing support for a deprecated manpage indexer.  :)
