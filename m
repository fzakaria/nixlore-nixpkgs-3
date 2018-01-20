From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Cava to 0.6.0
Date: Sat, 20 Jan 2018 21:25:13 +0000
Message-ID: <34090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34090
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been a few releases since the 0.4.2 release that is currently in nixpkgs.
I have tried to update the version number to 0.6.0 and the sha256 to `01maaq5pfd4a7zilgarwr1nl7jbqyrvir6w7ikchggsckrlk23wr`
Unfortunately that results in a compilation failure:
`gcc: error: /usr/local/lib: No such file or directory`

The cava package comes from github: https://github.com/karlstav/cava/releases
And is defined by the nix package: nixpkgs/pkgs/applications/audio/cava/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34090
