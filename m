From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [request] readline module
Date: Thu, 18 Jan 2018 03:08:52 +0000
Message-ID: <33993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33993
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have improved my local inputrc and was looking to merge the changes systemwide but I couldn't find a way to do so. I looked as how to change /etc/inputrc but it doesn't seem possible right now:
https://nixos.org/nixos/options.html#readline returns no result.
A quick grep shows `nixos/modules/programs/bash/inputrc` but my understanding is that inputrc is a readline file and not bash so it could deserve a separate module (with enhanced vi mode/emacs mode)


## Technical details

nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33993
