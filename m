From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Sun, 11 Aug 2019 12:35:03 +0000
Message-ID: <66249.c520224780@nixpkgs.nixlore.dev>
In-Reply-To: <66249@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#issuecomment-520224780
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you change the description to just?
> "Modern, statically-typed purely functional language"
> 
> It appears you've intersected two of them, and it seems like a lot of adjectives.

Done!

> 
> And I don't think we should use whitespace between the `meta` attributes.
> 

Done!

> Lastly, it fails to build on NixOS because of missing dependencies
> 
> ```
> libz.so.1 -> not found!
> libtinfo.so.5 -> not found!
> libgmp.so.10 -> not found!
> ```
> 
> so you need
> 
> * `zlib`
> * `ncurses`
> * `gpm`

Hmm, i guess this makes sense for nixos.  Shared libraries need to be declared, right?  
I've added the runtime dependencies.  

Done!
