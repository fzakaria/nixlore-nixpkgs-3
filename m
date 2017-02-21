From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idris-0.99 fix dependences
Date: Tue, 21 Feb 2017 14:44:28 +0000
Message-ID: <23048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23048
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install idris:
<pre>Configuring idris-0.99...
Setup: Encountered missing dependencies:
ieee754 ==0.7.*, safe ==0.3.9</pre>
but there are only ieee754-0.8.0 and safe-0.3.14
<pre># nixos-version
17.03pre101636.183eeb3 (Gorilla)
# nix-env --version
nix-env (Nix) 1.11.6
# nix-instantiate --eval '' -A lib.nixpkgsVersion
"17.03pre101636.183eeb3"</pre>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23048
