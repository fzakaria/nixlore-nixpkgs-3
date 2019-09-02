From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptpad: 3.0.0 -> 3.0.1
Date: Mon, 02 Sep 2019 23:21:42 +0000
Message-ID: <67975.c527256556@nixpkgs.nixlore.dev>
In-Reply-To: <67975@nixpkgs.nixlore.dev>
References: <67975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67975#issuecomment-527256556
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmh. This triggers a weird npm issue even though none of the dependencies have actually changed from 3.0.0.
```
builder for '/nix/store/wlnb9m3arywjr24478mv28g58pzwp7ir-node-cryptpad-3.0.1.drv' failed with exit code 1; last 10 log lines:
  get-folder-size@2.0.1 /nix/store/g3xcgynrgcsgxvvm7ky8zawzvk16zzgf-node-cryptpad-3.0.1/lib/node_modules/cryptpad/node_modules/get-folder-size
  gar@1.0.4 /nix/store/g3xcgynrgcsgxvvm7ky8zawzvk16zzgf-node-cryptpad-3.0.1/lib/node_modules/cryptpad/node_modules/gar
  tiny-each-async@2.0.3 /nix/store/g3xcgynrgcsgxvvm7ky8zawzvk16zzgf-node-cryptpad-3.0.1/lib/node_modules/cryptpad/node_modules/tiny-each-async
  npm ERR! cb() never called!
  
  npm ERR! This is an error with npm itself. Please report this error at:
  npm ERR!     <https://npm.community>
  
  npm ERR! A complete log of this run can be found in:
  npm ERR!     /build/.npm/_logs/2019-09-02T23_20_11_322Z-debug.log

```
