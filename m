From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commandergenius: 1822release -> 2.2.0
Date: Wed, 28 Mar 2018 06:48:12 +0000
Message-ID: <37929.c376780117@nixpkgs.nixlore.dev>
In-Reply-To: <37929@nixpkgs.nixlore.dev>
References: <37929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37929#issuecomment-376780117
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks wrong to me:

```
$ find `nix-build -A commandergenius`
/nix/store/m8iphz6zqy08yhqzkmmy2jqi2l65zhv8-commandergenius-2.2.0
/nix/store/m8iphz6zqy08yhqzkmmy2jqi2l65zhv8-commandergenius-2.2.0/build
/nix/store/m8iphz6zqy08yhqzkmmy2jqi2l65zhv8-commandergenius-2.2.0/build/source
/nix/store/m8iphz6zqy08yhqzkmmy2jqi2l65zhv8-commandergenius-2.2.0/build/source/build
/nix/store/m8iphz6zqy08yhqzkmmy2jqi2l65zhv8-commandergenius-2.2.0/build/source/build/$out
/nix/store/m8iphz6zqy08yhqzkmmy2jqi2l65zhv8-commandergenius-2.2.0/build/source/build/$out/share
…
```
