From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: support for sharing arbitrary directories between nixos-containers and host system
Date: Sun, 11 Oct 2015 05:34:31 +0000
Message-ID: <10315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10315
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for example, I'd like to set up a container with access to ~/dev/myproj, in which to run compilation, testing, and other dev-related stuff for my project. However after scouring the documentation, it seems that there is no way exposed to share an arbitrary directory into the container (though, clearly it's possible, since /nix/store is shared in this way)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10315
