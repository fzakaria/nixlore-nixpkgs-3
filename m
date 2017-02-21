From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: purescript-0.10.7 fix dependences
Date: Tue, 21 Feb 2017 08:46:17 +0000
Message-ID: <23036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23036
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install purescript, it says:
<pre>Configuring purescript-0.10.7...
Setup: Encountered missing dependencies:
aeson >=0.8 && <1.0,
http-client >=0.4.30 && <0.5,
pipes >=4.0.0 && <4.3.0,
websockets ==0.9.*</pre>
but there are only
aeson-0.7.0.6, aeson-1.0.2.1, aeson-1.1.0.0,
http-client-0.5.5, http-client-0.5.6
pipes-4.3.2
websockets-0.10.0.0
<pre># nixos-version
17.03pre101636.183eeb3 (Gorilla)
# nix-env --version
nix-env (Nix) 1.11.6
# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre101636.183eeb3"</pre>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23036
