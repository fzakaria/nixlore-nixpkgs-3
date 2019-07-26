From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*: 2019.1.3 -> 2019.2 (mostly); jetbrainsjdk: 11.0.2b164 -> 11.0.3b360.2
Date: Fri, 26 Jul 2019 06:36:47 +0000
Message-ID: <65383.c515328958@nixpkgs.nixlore.dev>
In-Reply-To: <65383@nixpkgs.nixlore.dev>
References: <65383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65383#issuecomment-515328958
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, building jetbrains.webstorm fails, others succeed

```
builder for '/nix/store/b1vwv58y4x4f80b616b8yn27jx21nj5x-webstorm-2019.2.drv' failed with exit code 1; last 6 log lines:
  unpacking sources
  unpacking source archive /nix/store/hb4ljqxfps1cgwj4shwrla3w9y7agwg0-WebStorm-2019.2.tar.gz
  source root is WebStorm-192.5728.87
  setting SOURCE_DATE_EPOCH to timestamp 1563790706 of file WebStorm-192.5728.87/product-info.json
  patching sources
  rm: cannot remove 'jre64': No such file or directory
```
