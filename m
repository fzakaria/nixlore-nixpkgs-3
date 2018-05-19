From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Few fixes for Prosody service
Date: Sat, 19 May 2018 02:46:58 +0000
Message-ID: <40302.c390373097@nixpkgs.nixlore.dev>
In-Reply-To: <40302@nixpkgs.nixlore.dev>
References: <40302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40302#issuecomment-390373097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40302&attempt_id=689dfeef-29be-4fd6-9b7c-19e35a087444)

Attempted: prosody

Partial log (click to expand)
```
shrinking /nix/store/v7kljlpk6qjg1ykpsjbbn3c9cl3mw60m-prosody-0.10.1/lib/prosody/util/hashes.so
shrinking /nix/store/v7kljlpk6qjg1ykpsjbbn3c9cl3mw60m-prosody-0.10.1/lib/prosody/util/encodings.so
gzipping man pages under /nix/store/v7kljlpk6qjg1ykpsjbbn3c9cl3mw60m-prosody-0.10.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v7kljlpk6qjg1ykpsjbbn3c9cl3mw60m-prosody-0.10.1/lib  /nix/store/v7kljlpk6qjg1ykpsjbbn3c9cl3mw60m-prosody-0.10.1/bin
patching script interpreter paths in /nix/store/v7kljlpk6qjg1ykpsjbbn3c9cl3mw60m-prosody-0.10.1
/nix/store/v7kljlpk6qjg1ykpsjbbn3c9cl3mw60m-prosody-0.10.1/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/hkdb5m6rxmmabha6w7ksn3kjnb8m362c-lua-5.1.5/bin/lua"
/nix/store/v7kljlpk6qjg1ykpsjbbn3c9cl3mw60m-prosody-0.10.1/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/hkdb5m6rxmmabha6w7ksn3kjnb8m362c-lua-5.1.5/bin/lua"
checking for references to /build in /nix/store/v7kljlpk6qjg1ykpsjbbn3c9cl3mw60m-prosody-0.10.1...
/nix/store/v7kljlpk6qjg1ykpsjbbn3c9cl3mw60m-prosody-0.10.1
```
