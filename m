From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] doc: organize chapters into parts, and reduce toc depth
Date: Mon, 21 Oct 2019 12:23:18 +0000
Message-ID: <71434.c544489912@nixpkgs.nixlore.dev>
In-Reply-To: <71434@nixpkgs.nixlore.dev>
References: <71434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71434#issuecomment-544489912
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual can be fetched with
```
nix-store --realise /nix/store/mh8c1nv2ib647q0mv7q2xknyngphdwbl-nixpkgs-manual --option trusted-public-keys fridh.cachix.org-1:5e0dtdPBS2DLqasR/uZ8Cf+YG7P3b3NZRLHm0/kU48k=  --option extra-substituters https://fridh.cachix.org
```
and viewed using
```
firefox /nix/store/mh8c1nv2ib647q0mv7q2xknyngphdwbl-nixpkgs-manual/share/doc/nixpkgs/manual.html
```

Idea for cachix or actually another tiny service. Allow users to present the contents of (selected) store paths directly by having it create out-links to a store on a web server.
