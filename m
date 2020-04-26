From: "dsyer" <dsyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Terminator is not rendering URLs with links
Date: Sun, 26 Apr 2020 10:40:48 +0000
Message-ID: <86049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86049
X-GitHub-Login: dsyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terminator comes with 3 URL handlers. If you open up Preferences in the nix version of Terminator (installed via nix-env) it looks identical to a "normal" Ubuntu one, and the plugins show as "installed". But when a URL is on the console it is not rendered specially, and the right-click menu does not pick up the "Open Link" item, like it should.

UPDATE: I just tried it in a "Live CD" VM with nixos 20.03 and that works as expected. So it's only when I install terminator in my Ubuntu host (20.04) that the URL links are broken.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86049
