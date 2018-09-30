From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-mapnik: Fix build
Date: Sun, 30 Sep 2018 15:56:57 +0000
Message-ID: <47557.c425730886@nixpkgs.nixlore.dev>
In-Reply-To: <47557@nixpkgs.nixlore.dev>
References: <47557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47557#issuecomment-425730886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47557&attempt_id=088d8caf-c06c-4846-9d29-188d98845793)

Attempted: python2Packages.python-mapnik, python3Packages.python-mapnik

Partial log (click to expand)
```
plugins/input/topojson/topojson_datasource.cpp:174:0: warning: ignoring return value of 'size_t fread(void*, size_t, size_t, FILE*)', declared with attribute warn_unused_result [-Wunused-result]
         std::fread(&file_buffer[0], file.size(), 1, file.get());

c++ -o plugins/input/topojson/topojson_featureset.os -c -std=c++11 -fvisibility=hidden -fvisibility-inlines-hidden -Wall -pthread -ftemplate-depth-300 -Wsign-compare -Wshadow -O3 -fPIC -DMAPNIK_MEMORY_MAPPED_FILE -DMAPNIK_HAS_DLCFN -DBIGINT -DBOOST_REGEX_HAS_ICU -DHAVE_JPEG -DMAPNIK_USE_PROJ4 -DHAVE_PNG -DHAVE_WEBP -DHAVE_TIFF -DLINUX -DMAPNIK_THREADSAFE -DBOOST_SPIRIT_NO_PREDEFINED_TERMINALS=1 -DBOOST_PHOENIX_NO_PREDEFINED_TERMINALS=1 -DBOOST_SPIRIT_USE_PHOENIX_V3=1 -DNDEBUG -Ideps -Ideps/mapbox/variant/include -Ideps/agg/include -Iinclude -I/nix/store/6d2bmjmzsxw3gy7pgaiisqggab77bygz-sqlite-3.24.0-dev/include -I/nix/store/7dj46v38p72n3aiklhbh94f4xrjrkdp0-icu4c-59.1-dev/include -I/nix/store/9fcfbnvcakgswg97s2c68p2awxhs2khp-harfbuzz-1.8.8-dev/include -I/nix/store/ay7h083ivv8dcw7l4x0w1xb85nxjhi55-freetype-2.9-dev/include -I/nix/store/psp7qlrkz6sgfiah8cw4n85ibhh18jjm-libjpeg-turbo-1.5.3-dev/include -I/nix/store/jyqah6h603gd2k2ila68sraprxy81d3j-proj-4.9.3/include -I/nix/store/fpigymkx8bn1mlz1klz0bl4fdgx597mv-libpng-apng-1.6.34-dev/include -I/nix/store/c7f0dg0ki7nq90jafh7b138hzc4calzp-libwebp-1.0.0/include -I/nix/store/rkv4idlsqc41b9csq7maafhw4njz56v3-libtiff-4.0.9-dev/include -I/nix/store/lxwan0p8rsswrzbqnxd82404n094dy2j-boost-1.67_0-dev/include -I/nix/store/893c9m5cx19x2b69f6xhxx6lmbsp79k5-postgresql-9.6.10/include -I/nix/store/c65gpsl7pqvc3nazjxj15lvq2iaf7axa-gdal-2.3.1/include plugins/input/topojson/topojson_featureset.cpp
c++ -o plugins/input/topojson/topojson_featureset.os -c -std=c++11 -fvisibility=hidden -fvisibility-inlines-hidden -Wall -pthread -ftemplate-depth-300 -Wsign-compare -Wshadow -O3 -fPIC -DMAPNIK_MEMORY_MAPPED_FILE -DMAPNIK_HAS_DLCFN -DBIGINT -DBOOST_REGEX_HAS_ICU -DHAVE_JPEG -DMAPNIK_USE_PROJ4 -DHAVE_PNG -DHAVE_WEBP -DHAVE_TIFF -DLINUX -DMAPNIK_THREADSAFE -DBOOST_SPIRIT_NO_PREDEFINED_TERMINALS=1 -DBOOST_PHOENIX_NO_PREDEFINED_TERMINALS=1 -DBOOST_SPIRIT_USE_PHOENIX_V3=1 -DNDEBUG -Ideps -Ideps/mapbox/variant/include -Ideps/agg/include -Iinclude -I/nix/store/6d2bmjmzsxw3gy7pgaiisqggab77bygz-sqlite-3.24.0-dev/include -I/nix/store/7dj46v38p72n3aiklhbh94f4xrjrkdp0-icu4c-59.1-dev/include -I/nix/store/9fcfbnvcakgswg97s2c68p2awxhs2khp-harfbuzz-1.8.8-dev/include -I/nix/store/ay7h083ivv8dcw7l4x0w1xb85nxjhi55-freetype-2.9-dev/include -I/nix/store/psp7qlrkz6sgfiah8cw4n85ibhh18jjm-libjpeg-turbo-1.5.3-dev/include -I/nix/store/jyqah6h603gd2k2ila68sraprxy81d3j-proj-4.9.3/include -I/nix/store/fpigymkx8bn1mlz1klz0bl4fdgx597mv-libpng-apng-1.6.34-dev/include -I/nix/store/c7f0dg0ki7nq90jafh7b138hzc4calzp-libwebp-1.0.0/include -I/nix/store/rkv4idlsqc41b9csq7maafhw4njz56v3-libtiff-4.0.9-dev/include -I/nix/store/p63si3sayqf9x34z3y5zrb2dkwrdf885-boost-1.67_0-dev/include -I/nix/store/893c9m5cx19x2b69f6xhxx6lmbsp79k5-postgresql-9.6.10/include -I/nix/store/c65gpsl7pqvc3nazjxj15lvq2iaf7axa-gdal-2.3.1/include plugins/input/topojson/topojson_featureset.cpp
building of '/nix/store/06da9gngjgb7wh87pzhd4cwvcgjbb2kh-mapnik-3.0.20.drv' timed out after 3600 seconds
building of '/nix/store/ayq370xsgs38754pnmyqlfj33f4cabsr-mapnik-3.0.20.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/kn52zgczqvpmm6fnh2is0767z8q1lasl-python2.7-python-mapnik-3.0.16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v0ifz1xbrnpckmcr6vl854dyb41nv254-python3.6-python-mapnik-3.0.16.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kn52zgczqvpmm6fnh2is0767z8q1lasl-python2.7-python-mapnik-3.0.16.drv', '/nix/store/v0ifz1xbrnpckmcr6vl854dyb41nv254-python3.6-python-mapnik-3.0.16.drv' failed
```
