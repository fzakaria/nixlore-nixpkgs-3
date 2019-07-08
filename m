From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AMD Ryzen 3000 RDRAND Workaround
Date: Mon, 08 Jul 2019 13:04:26 +0000
Message-ID: <64443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64443
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Early adopters of the new Ryzens CPUs might find themselves in front of an unbootable system, even though the workaround is already upstream (https://github.com/systemd/systemd/pull/12536/commits/1c53d4a070edbec8ad2d384ba0014d0eb6bae077)

Does not (yet) affect me, but it seems to be affecting every Ryzen-Linux-review.

see: 
https://www.phoronix.com/scan.php?page=article&item=ryzen-3700x-3900x-linux&num=2
(german) https://www.heise.de/newsticker/meldung/Ryzen-3000-Bekannter-Fehler-bringt-viele-Linux-Distributionen-zu-Fall-4465220.html

I'd make a PR, if i'd knew the caveats of nixos' systemd fork.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64443
