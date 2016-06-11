From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Script to convert a single user nix installation to a multi user one
Date: Sat, 11 Jun 2016 13:59:35 +0000
Message-ID: <16142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16142
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've spent a couple of days figuring out how to convert a single user nix installation on Ubuntu, there were a couple of fiddly issues so I've written instructions for this process.

@cleverca22 suggested to make this into a package then a user can `nix-env -iA nixpkgs.upgrade-to-multi-user && upgrade-to-multi-user` to switch to a multi user system.

This issue is mainly to remind me to package this up in a neat, safe script and add it to nixpgs.

The instructions are here https://gist.github.com/expipiplus1/e571ce88c608a1e83547c918591b149f

I'd really value some feedback on these instructions, as I'm certain that there's room for improvement. 

Testers would be super too :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16142
