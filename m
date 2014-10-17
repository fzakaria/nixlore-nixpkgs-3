From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tsocks script needs hard-coded directory paths replaced
Date: Fri, 17 Oct 2014 06:56:00 +0000
Message-ID: <4564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4564
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tsocks package creates a shell script (`/nix/store/xxx-tsocks/bin/tsocks`) that can be used to run a command with `LD_PRELOAD` set to the tsocks library.  However, it is hard-coded to use `/usr/lib/libtsocks.so`.

It should be changed to use `/nix/store/xxx-tsocks/lib/libtsocks.so`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4564
