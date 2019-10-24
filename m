From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: facetimehd-firmware can't be built: url for osxupd10.11.5.dmg returns 404
Date: Thu, 24 Oct 2019 21:59:29 +0000
Message-ID: <71952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71952
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ cd ~/code/nixpkgs
$ git rebase -i channels/nixos-unstable # be on nixos-unstable
$ nix-build -A facetimehd-firmware

these derivations will be built:
  /nix/store/93p5ac1jahin53k6ww7mi4af74qv4324-unpack.drv
  /nix/store/bpm9g699manqjnj8l04grd715dhzk7i1-osxupd10.11.5.dmg.drv
  /nix/store/mx6cr7r0zw08d35jiab72han6whjlgwn-facetimehd-firmware-1.43_4.drv
building '/nix/store/93p5ac1jahin53k6ww7mi4af74qv4324-unpack.drv'...
building '/nix/store/bpm9g699manqjnj8l04grd715dhzk7i1-osxupd10.11.5.dmg.drv'...

trying https://support.apple.com/downloads/DL1877/en_US/osxupd10.11.5.dmg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download osxupd10.11.5.dmg from any mirror
builder for '/nix/store/bpm9g699manqjnj8l04grd715dhzk7i1-osxupd10.11.5.dmg.drv' failed with exit code 1
cannot build derivation '/nix/store/mx6cr7r0zw08d35jiab72han6whjlgwn-facetimehd-firmware-1.43_4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mx6cr7r0zw08d35jiab72han6whjlgwn-facetimehd-firmware-1.43_4.drv' failed


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71952
