From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature] Implement programs.fish.enableCompletion
Date: Tue, 12 Nov 2019 00:34:45 +0000
Message-ID: <73264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73264
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
There already exists `programs.bash.enableCompletion` and 	`programs.zsh.enableCompletion` options, however, there is no such option for the fish shell. I think this could be very useful. Right now, there's no auto-completion in fish shell when trying to use commands like `nix-env -iA`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73264
