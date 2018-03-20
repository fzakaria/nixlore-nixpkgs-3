From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: 1.8.2 -> 1.8.4
Date: Tue, 20 Mar 2018 08:16:39 +0000
Message-ID: <37418.c374511061@nixpkgs.nixlore.dev>
In-Reply-To: <37418@nixpkgs.nixlore.dev>
References: <37418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37418#issuecomment-374511061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37418&attempt_id=429b4fb7-425b-45aa-9450-8a0002aeab21)

Attempted: electron

Partial log (click to expand)
```
building '/nix/store/nm9h3dva4sa6cfzsqw73jy48hkn0h9dk-electron-v1.8.4-darwin-x64.zip.drv'...

trying https://github.com/electron/electron/releases/download/v1.8.4/electron-v1.8.4-darwin-x64.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   619    0   619    0     0   1111      0 --:--:-- --:--:-- --:--:--  1109
100 46.1M  100 46.1M    0     0  9392k      0  0:00:05  0:00:05 --:--:-- 11.9M
output path '/nix/store/klx01da9bwam74p31waj5hs303q3jc15-electron-v1.8.4-darwin-x64.zip' has sha256 hash '04bkzfjml031sqsimv880j6fzkix61gypl4awzi3lpw3hrw6hg5s' when '0pq587vr1i87jdwcpbf6n136i9dp6i39dp5s95kihnm9qglxr42b' was expected
cannot build derivation '/nix/store/0mzrbdx4gixyw82knvp7a1cm34lpfx72-electron-1.8.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0mzrbdx4gixyw82knvp7a1cm34lpfx72-electron-1.8.4.drv' failed
```
