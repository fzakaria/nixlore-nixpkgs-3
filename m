From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sauerbraten: sauerbraten_client segfaults
Date: Sun, 01 Mar 2015 10:29:24 +0000
Message-ID: <6612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6612
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

just installed "sauerbraten", and it segfaults on startup:

```
$ sauerbraten_client
init: sdl
Library: SDL 1.2.15
init: net
init: game
init: video
/home/m/.nix-profile/bin/sauerbraten_client: Line 3: 5190 Segmentation fault ./bin_unix/native_client "$@"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6612
