From: "kazcw" <kazcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser-bundle-bin no longer available from mirrors
Date: Fri, 05 Jul 2019 23:18:27 +0000
Message-ID: <64361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64361
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[user@machine:~]$ nix-shell -p tor-browser-bundle-bin
these derivations will be built:
  /nix/store/fdas7z9nxc0hv087vlcazibq8pvzbysk-torbrowser.desktop.drv
  /nix/store/mvsdahhywqpqcp9f7ly1pyxn485pdy8i-tor-browser-linux64-8.0.8_en-US.tar.xz.drv
  /nix/store/faxypah6i57a5sc69s7r6rv2cq8x3syi-tor-browser-bundle-bin-8.0.8.drv
building '/nix/store/mvsdahhywqpqcp9f7ly1pyxn485pdy8i-tor-browser-linux64-8.0.8_en-US.tar.xz.drv'...
building '/nix/store/fdas7z9nxc0hv087vlcazibq8pvzbysk-torbrowser.desktop.drv'...

trying https://github.com/TheTorProject/gettorbrowser/releases/download/v8.0.8/tor-browser-linux64-8.0.8_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://dist.torproject.org/torbrowser/8.0.8/tor-browser-linux64-8.0.8_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download tor-browser-linux64-8.0.8_en-US.tar.xz from any mirror
builder for '/nix/store/mvsdahhywqpqcp9f7ly1pyxn485pdy8i-tor-browser-linux64-8.0.8_en-US.tar.xz.drv' failed with exit code 1
cannot build derivation '/nix/store/faxypah6i57a5sc69s7r6rv2cq8x3syi-tor-browser-bundle-bin-8.0.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/faxypah6i57a5sc69s7r6rv2cq8x3syi-tor-browser-bundle-bin-8.0.8.drv' failed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64361
