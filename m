From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Libprefixed to multioutput/heimdal
Date: Mon, 30 Jul 2018 17:02:08 +0000
Message-ID: <42295.c408936500@nixpkgs.nixlore.dev>
In-Reply-To: <42295@nixpkgs.nixlore.dev>
References: <42295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42295#issuecomment-408936500
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Jul 23, 2018 at 08:17:09AM -0700, Matthew Bauer wrote:
> matthewbauer commented on this pull request.
> 
> > @@ -21,53 +16,49 @@ stdenv.mkDerivation rec {
>      sha256 = "1j38wjj4k0q8vx168k3d3k0fwa8j1q5q8f2688nnx1b9qgjd6w1d";
>    };
>  
> +  outputs = [ "out" "bin" "dev" "man" "info" ];
> 
> I would just leave out the bin output. It is fine to have binaries in out.
> 

Ok, I do it on this week.
