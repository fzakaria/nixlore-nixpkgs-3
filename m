From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: some unicode does not display correctly in chromium
Date: Sat, 26 Sep 2015 17:55:44 +0000
Message-ID: <10077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10077
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the example of
http://www.madore.org/~david/misc/unitest/#confucius

which renders correctly in firefox (the text in that section matches the image), but not in chromium (I see some placeholder boxes)

my font configuration is exactly that given in https://nixos.org/wiki/Fonts. I'm running nixos-unstable. I don't have flash enabled, or any other modifications to the default chromium package.

From a bit of research, I've found that it might be the case that chromium restricts access to system fonts in some way, as a privacy aid - possibly that is to blame.

Note: this occurs without any addons (running chromium as `chromium --incognito`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10077
