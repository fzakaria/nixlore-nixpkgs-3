From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect information in `nix-channel --help`
Date: Fri, 13 Feb 2015 13:32:07 +0000
Message-ID: <6330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6330
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
in `nix-channel --help`, the quick overview of the options, on the top, mentions (incorrectly) that the option `--remove` has to be used with an `url`.

In the complete explanation of the options, however, it correctly mentions that `--remove` has to be used with the `name` of the channel (like nixpkgs).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6330
