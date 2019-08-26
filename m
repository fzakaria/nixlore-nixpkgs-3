From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Mon, 26 Aug 2019 05:02:45 +0000
Message-ID: <67187.c524716443@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-524716443
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @tdenniston , After using the patch now we are reaching a point where tiledb library is building. But the build error for tiledb_unit is same as before. please see the attached file 
[tiledb_unit-error_1.6.2_patch.txt](https://github.com/NixOS/nixpkgs/files/3539460/tiledb_unit-error_1.6.2_patch.txt)

```
/build/TileDB-21279ea/test/src/unit-capi-consolidation.cc:2946:7: error: unused variable 'has_key' [-Werror=unused-variable]
   int has_key;
       ^~~~~~~
cc1plus: all warnings being treated as errors
make[7]: *** [test/CMakeFiles/tiledb_unit.dir/build.make:193: test/CMakeFiles/tiledb_unit.dir/src/unit-capi-consolidation.cc.o] Error 1
```
Thanks.
