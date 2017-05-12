From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: skypeforlinux hash mismatch
Date: Fri, 12 May 2017 07:57:13 +0000
Message-ID: <25729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25729
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

skypeforlinux doesn't build:

<pre>
output path ‘/nix/store/xpd37szphzwvryjghp2z4kg7bjgvgmqz-skypeforlinux-64.deb’ has sha256 hash ‘1dwyj5wm2amkysbnzxsskq6sl7rbqggm6n4sabnq7wd5xnbq4i06’ when ‘18v861x0n2q2jaglap8193sia476dwkwr0ccfzl29mi5ijma24ml’ was expected
</pre>

### Steps to reproduce

``nix-build -A skypeforlinux``

## Technical details

* System: 17.09.git.d282d6b (Hummingbird)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.09.git.7746327080M
* Sandboxing enabled: No

cc @PanAeon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25729
