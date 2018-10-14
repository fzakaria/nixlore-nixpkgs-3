From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.2.0 -> 3.3.0
Date: Sun, 14 Oct 2018 11:34:52 +0000
Message-ID: <48390.c429619081@nixpkgs.nixlore.dev>
In-Reply-To: <48390@nixpkgs.nixlore.dev>
References: <48390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48390#issuecomment-429619081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48390&attempt_id=8ad60108-8884-420b-91ab-4a1525f1a287)

Attempted: nlohmann_json

Partial log (click to expand)
```
-- Up-to-date: /nix/store/b6lr4m9wjbwwkpnv92hvsfm985b4z9i4-nlohmann_json-3.3.0/include/nlohmann
-- Up-to-date: /nix/store/b6lr4m9wjbwwkpnv92hvsfm985b4z9i4-nlohmann_json-3.3.0/include/nlohmann/json.hpp
-- Installing: /nix/store/b6lr4m9wjbwwkpnv92hvsfm985b4z9i4-nlohmann_json-3.3.0/lib/cmake/nlohmann_json/nlohmann_jsonConfig.cmake
-- Installing: /nix/store/b6lr4m9wjbwwkpnv92hvsfm985b4z9i4-nlohmann_json-3.3.0/lib/cmake/nlohmann_json/nlohmann_jsonConfigVersion.cmake
-- Installing: /nix/store/b6lr4m9wjbwwkpnv92hvsfm985b4z9i4-nlohmann_json-3.3.0/lib/cmake/nlohmann_json/nlohmann_jsonTargets.cmake
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6lr4m9wjbwwkpnv92hvsfm985b4z9i4-nlohmann_json-3.3.0/lib
patching script interpreter paths in /nix/store/b6lr4m9wjbwwkpnv92hvsfm985b4z9i4-nlohmann_json-3.3.0
/nix/store/b6lr4m9wjbwwkpnv92hvsfm985b4z9i4-nlohmann_json-3.3.0
```
