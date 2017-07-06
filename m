From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Does stdenv need to be a derivation?
Date: Thu, 06 Jul 2017 15:50:42 +0000
Message-ID: <27178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27178
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure why stdenv is a derivation. I think it would be cleaner for it to just be an attribute set. This might mean migrating some logic from bash in `setup.sh` to Nix expressions, but that is probably a good thing anyways.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27178
