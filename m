From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Fri, 23 Aug 2019 05:44:20 +0000
Message-ID: <67187.c524180663@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-524180663
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @tdenniston , Please also find attached the error log from my machine.
`[ 51%] Building CXX object tiledb/CMakeFiles/TILEDB_CORE_OBJECTS.dir/sm/kv/kv.cc.o
In file included from /build/TileDB-1208899/tiledb/../tiledb/sm/rtree/rtree.h:44:0,
                 from /build/TileDB-1208899/tiledb/../tiledb/sm/fragment/fragment_metadata.h:41,
                 from /build/TileDB-1208899/tiledb/sm/fragment/fragment_metadata.cc:34:
/build/TileDB-1208899/tiledb/../tiledb/sm/subarray/subarray.h:529:8: error: 'map' in namespace 'std' does not name a template type
   std::map<std::vector<uint8_t>, size_t> tile_coords_map_;
        ^~~`
[tiledb-error_1.6.2.txt](https://github.com/NixOS/nixpkgs/files/3532956/tiledb-error_1.6.2.txt)

Used Tiledb is :
```
   name = "tiledb";
    version = "1.6.2";
    url = "https://github.com/TileDB-Inc/TileDB";
    rev = "12088997fd4a72db6d9ee726c493e73ea38fb67d";
    sha256 = "sha256:0j0f2jmaxv4idywk3wxvziv69aqizi0z8kd54qi4rwnw2b6w3nsr";

```
Thanks.
