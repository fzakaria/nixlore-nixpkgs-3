From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide builder or tool for Electron
Date: Sat, 08 Sep 2018 17:31:55 +0000
Message-ID: <46382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46382
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the popularity of Electron growing, there should be a standard tool for building Electron projects. There is the `node2nix` project which helps with building the applications, but it doesn't know about Electron and Electron can't find the packages that `node2nix` installs.

From what I can tell, the only Electron apps available in nixpkgs are Atom and `nyalas-mail-bin`, and both have very long custom build commands.

Let's work to get Electron apps on NixOS! This includes VSCode, Discord, and many others!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46382
