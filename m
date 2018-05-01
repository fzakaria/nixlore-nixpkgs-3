From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace `command-not-found' with nix-index
Date: Tue, 01 May 2018 03:23:33 +0000
Message-ID: <39789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39789
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs has created a useful project called nix-index which provides an index of files built by Hydra

https://github.com/bennofs/nix-index

In many ways it is similar to command-not-found.pl. Some advantages of nix-index, though:

- works outside of NixOS
- has indexes for ALL files, not just those in /bin/
- written in Rust instead of Perl

I'm wondering whether people think this would be worthwhile to do? Instead of shipping channels with programs.sqlite we could include the generated nix-index. It would probably be slightly larger but also much more versatile.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39789
