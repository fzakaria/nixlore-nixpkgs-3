From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gtk3: 3.24.8 -> 3.24.10, meson!
Date: Fri, 19 Jul 2019 16:54:34 +0000
Message-ID: <63874.c513300516@nixpkgs.nixlore.dev>
In-Reply-To: <63874@nixpkgs.nixlore.dev>
References: <63874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63874#issuecomment-513300516
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh The path handling for their pkgconfig file's wasn't great and `includeddir` ended up like
```
includedir=/nix/store/k0zdsqmhiqc4a9inyix4nnghizkjq4n9-gtk+3-3.24.10-dev//nix/store/k0zdsqmhiqc4a9inyix4nnghizkjq4n9-gtk+3-3.24.10-dev/include
```

That patch should be fairly simple I think, incoming soon.
