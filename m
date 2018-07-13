From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.46.1 -> 0.47.0
Date: Fri, 13 Jul 2018 15:08:08 +0000
Message-ID: <42994.c404861633@nixpkgs.nixlore.dev>
In-Reply-To: <42994@nixpkgs.nixlore.dev>
References: <42994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42994#issuecomment-404861633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42994&attempt_id=e2f350e4-65b2-4960-b01f-d64ff15f40a4)

Attempted: json-glib, systemd

Partial log (click to expand)
```

trying https://files.pythonhosted.org/packages/source/m/meson/meson-0.47.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0

100 1217k  100 1217k    0     0  25.8M      0 --:--:-- --:--:-- --:--:-- 25.8M
cannot build derivation ‘/nix/store/x41dkq12pksvpqk65p9hbybdxdpn8gsd-meson-0.47.0.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/85xkfwm41gjl2cdpmli5ah4383acnfaq-json-glib-1.4.2.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/1nsdmm2w9fwfphi4if6rhqgb3gzbdzz0-systemd-238.drv’: 5 dependencies couldn't be built
error: build of ‘/nix/store/1nsdmm2w9fwfphi4if6rhqgb3gzbdzz0-systemd-238.drv’, ‘/nix/store/85xkfwm41gjl2cdpmli5ah4383acnfaq-json-glib-1.4.2.drv’ failed
```
