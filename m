From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatically link OS X applications to ~/Applications
Date: Thu, 23 Jun 2016 13:48:30 +0000
Message-ID: <16455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16455
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, when installing macOS GUI applications like iTerm2 or Sequel Pro, you always have to manually symlink the applications from `~/.nix-profile/Applications` to `~/Applications`. This is bad user experience. E.g. homebrew cask can automatically do this for me.

Maybe we can find a way to do this automatically if the host OS is macOS. Let me know what you think about this idea :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16455
