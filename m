From: "monokrome" <monokrome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alacritty using separate repository?
Date: Tue, 24 Apr 2018 22:20:30 +0000
Message-ID: <39446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39446
X-GitHub-Login: monokrome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Alacritty is using a repository that is out-of-date and is not the actual alacritty repository. This seems dangerous, since I assume that most users will expect the package to be built from the package maintainer's distribution itself.

Installing alacritty uses the repository as defined here: 

https://github.com/NixOS/nixpkgs/blob/1b480c8538303f4e987278b259e0f0decd14bf18/pkgs/applications/misc/alacritty/default.nix#L40

The actual source repository for alacritty is at:

https://github.com/jwilm/alacritty

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39446
