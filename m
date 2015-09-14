From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [gitit]: Cannot override staticDir or templatesDir
Date: Mon, 14 Sep 2015 20:57:03 +0000
Message-ID: <9863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9863
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It tells me that these variables already exist in the configuration.

In fact, these variables are set [here](https://github.com/NixOS/nixpkgs/blob/d5505ae75732b3313015804b915aca30746767cd/nixos/modules/services/misc/gitit.nix#L646). I don't know why this needs to be done the way it is done, but I'd really like to be able to move my `staticDir` and `templatesDir` to other places.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9863
