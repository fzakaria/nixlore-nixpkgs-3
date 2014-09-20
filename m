From: "thespacepanda" <thespacepanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using zsh as your default shell makes nix-shell have a strange prompt
Date: Sat, 20 Sep 2014 01:50:01 +0000
Message-ID: <4178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4178
X-GitHub-Login: thespacepanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only came up after making zsh my default shell. when I run nix-shell, I get a prompt that looks like this: []$NORMALPROMPT[]. This is quite cumbersome as the up arrow and tab functionality is also missing. However, the problem can be worked around by running nix-shell --command zsh, which doesn't work with --pure, and doesn't seem to pull in the correct path.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4178
