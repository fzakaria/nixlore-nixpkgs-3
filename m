From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-platform-tools: 23.0.1 -> 24, etc.
Date: Thu, 21 Jul 2016 14:55:02 +0000
Message-ID: <16324.c234279424@nixpkgs.nixlore.dev>
In-Reply-To: <16324@nixpkgs.nixlore.dev>
References: <16324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16324#issuecomment-234279424
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think travis is going to be useless in this case

```
***

Unfortunately, we may not download file flashtool-0.9.14.0-linux.tar.7z automatically.

Please, go to http://dfiles.eu/files/n8c1c3pgc to download it yourself, and add it to the Nix store

using either

  nix-store --add-fixed sha256 flashtool-0.9.14.0-linux.tar.7z

or

  nix-prefetch-url --type sha256 file:///path/to/flashtool-0.9.14.0-linux.tar.7z

***
```

i'd vote for merging this and fixing afterwards what is broken.
