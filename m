From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.51.0.72 -> 8.54.0.85
Date: Sun, 17 Nov 2019 22:51:38 +0000
Message-ID: <72850.c554796919@nixpkgs.nixlore.dev>
In-Reply-To: <72850@nixpkgs.nixlore.dev>
References: <72850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72850#issuecomment-554796919
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b: It does not exist anymore: https://repo.skype.com/deb/pool/main/s/skypeforlinux/
```
> git rev-parse HEAD                                                                                  
c0c062da7b3e20ec3b6c9416bc03cb3fc61df4b8

> nix-build -I nixpkgs=$(pwd) '<nixpkgs>' -A pkgs.skypeforlinux                                             release-19.09 [c0c062da7b3] untracked

these derivations will be built:
  /nix/store/f8gyiby845s8wxlwy37dfbyiyz622gv9-skypeforlinux_8.51.0.86_amd64.deb.drv
  /nix/store/c1yan6hs2clfhrcg6w7vkjqhikg91mgl-skypeforlinux-8.51.0.86.drv
building '/nix/store/f8gyiby845s8wxlwy37dfbyiyz622gv9-skypeforlinux_8.51.0.86_amd64.deb.drv'...

trying https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_8.51.0.86_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download skypeforlinux_8.51.0.86_amd64.deb from any mirror
builder for '/nix/store/f8gyiby845s8wxlwy37dfbyiyz622gv9-skypeforlinux_8.51.0.86_amd64.deb.drv' failed with exit code 1
cannot build derivation '/nix/store/c1yan6hs2clfhrcg6w7vkjqhikg91mgl-skypeforlinux-8.51.0.86.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c1yan6hs2clfhrcg6w7vkjqhikg91mgl-skypeforlinux-8.51.0.86.drv' failed
```
