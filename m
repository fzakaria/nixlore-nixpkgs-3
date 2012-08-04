From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [spotify] spotify-client_0.8.3.278.g21c7566.632-1_amd64.deb not found
Date: Sat, 04 Aug 2012 17:47:32 +0000
Message-ID: <83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [repository of spotify](http://repository.spotify.com/pool/non-free/s/spotify/) no longer contains the version requested by the package.

``````
[ja@spof:~/src/nixpkgs/pkgs]$ nix-env -i spotify
installing `spotify-0.8.3.278'
these derivations will be built:
  /nix/store/g7qps7pb2l2w8wrsavsxfpi42is1yrp1-spotify-0.8.3.278.drv
  /nix/store/nx7b4i9h1z6dkfcjxm1ay7ga0gf1zpfy-spotify-client_0.8.3.278.g21c7566.632-1_amd64.deb.drv
building path(s) `/nix/store/92wsz0giz7i94a9pa79bfyd0jz25l9y3-spotify-client_0.8.3.278.g21c7566.632-1_amd64.deb'

trying http://repository.spotify.com/pool/non-free/s/spotify/spotify-client_0.8.3.278.g21c7566.632-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download spotify-client_0.8.3.278.g21c7566.632-1_amd64.deb from any mirror
builder for `/nix/store/nx7b4i9h1z6dkfcjxm1ay7ga0gf1zpfy-spotify-client_0.8.3.278.g21c7566.632-1_amd64.deb.drv' failed with exit code 1
cannot build derivation `/nix/store/g7qps7pb2l2w8wrsavsxfpi42is1yrp1-spotify-0.8.3.278.drv': 1 dependencies couldn't be built
error: build of `/nix/store/g7qps7pb2l2w8wrsavsxfpi42is1yrp1-spotify-0.8.3.278.drv' failed```
``````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83
