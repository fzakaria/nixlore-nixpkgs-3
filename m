From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages_ghc782, Darwin and dynamic linking
Date: Thu, 17 Apr 2014 09:56:55 +0000
Message-ID: <2280.c40698713@nixpkgs.nixlore.dev>
In-Reply-To: <2280@nixpkgs.nixlore.dev>
References: <2280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2280#issuecomment-40698713
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently this build was picked up from a cache:

```
*** Downloading ‘http://cache.nixos.org/nar/0kgkix7nzrgnrg182vkr3wv3kip5vrmkv9jmj2cikaf6970sqjkw.nar.xz’ to ‘/nix/store/2vpzh5g4r9qq0189kd5cl5d2j26d5bvi-ghc-7.8.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 61.1M  100 61.1M    0     0  1300k      0  0:00:48  0:00:48 --:--:-- 1031k

fetching path `/nix/store/2vrfbhdirll4cccxvjfm67bm5nw80y0m-ghc-7.8.2-wrapper'...

*** Downloading ‘http://cache.nixos.org/nar/1716ssdfhm85yaz9vldd8m6fpjapbfnnzwbc84m6bakdkjsx8kwv.nar.xz’ to ‘/nix/store/2vrfbhdirll4cccxvjfm67bm5nw80y0m-ghc-7.8.2-wrapper’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   768  100   768    0     0   2628      0 --:--:-- --:--:-- --:--:--  2648

/nix/store/2vrfbhdirll4cccxvjfm67bm5nw80y0m-ghc-7.8.2-wrapper
```
