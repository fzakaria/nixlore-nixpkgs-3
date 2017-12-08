From: "rowhit" <rowhit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuTLS fails to build for non-default nix store: Several packages fails to build because of mismatched sha256 hash
Date: Fri, 08 Dec 2017 19:52:51 +0000
Message-ID: <32052.c350356437@nixpkgs.nixlore.dev>
In-Reply-To: <32052@nixpkgs.nixlore.dev>
References: <32052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32052#issuecomment-350356437
X-GitHub-Login: rowhit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to change hash for pkgs/data/misc/dns-root-data/default.nix for branch 17.09
    # old hash
    #sha256 = "01n4bqf95kbvig1hahqzmmdkpn4v7mzfc1p944gq922i5j3fjr92";
    # new hash
    sha256 = "05nlfqvny1hy2kwaf03qb7bwcpxncfp6ds0b14symqgl9csziz1i";
