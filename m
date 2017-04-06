From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Source Han Serif font
Date: Thu, 06 Apr 2017 12:12:10 +0000
Message-ID: <24624.c292154895@nixpkgs.nixlore.dev>
In-Reply-To: <24624@nixpkgs.nixlore.dev>
References: <24624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24624#issuecomment-292154895
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting 404s when trying to build this:

```
> nix-build -A source-han-serif-japanese
these derivations will be built:
  /nix/store/snvnvwj2kzhvpq82b256ddv3c4iwxc3x-SourceHanSerifJ_EL-M.zip.drv
  /nix/store/yhrwin5z1hz1xw7igxb074k89kyi68k3-SourceHanSerifJ_SB-H.zip.drv
  /nix/store/f2xflwxgdl76rz7ljsvml9jdb57ha7wv-source-han-serif-japanese-1.000R.drv
building path(s) ‘/nix/store/9ln9zwri8l0w48m6cnwssrz1rxs96b8w-SourceHanSerifJ_EL-M.zip’
building path(s) ‘/nix/store/j077z4cg0x6fklpfgm2s2zpmbm1mgi94-SourceHanSerifJ_SB-H.zip’


trying https://github.com/adobe-fonts/source-han-serif/raw/f6cf97d92b22e7bd77e355a61fe549ae44b6de76/SubsetOTF/SourceHanSerifJ_SB-H.zip
trying https://github.com/adobe-fonts/source-han-serif/raw/f6cf97d92b22e7bd77e355a61fe549ae44b6de76/SubsetOTF/SourceHanSerifJ_EL-M.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download SourceHanSerifJ_SB-H.zip from any mirror
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download SourceHanSerifJ_EL-M.zip from any mirror
builder for ‘/nix/store/yhrwin5z1hz1xw7igxb074k89kyi68k3-SourceHanSerifJ_SB-H.zip.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/f2xflwxgdl76rz7ljsvml9jdb57ha7wv-source-han-serif-japanese-1.000R.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/f2xflwxgdl76rz7ljsvml9jdb57ha7wv-source-han-serif-japanese-1.000R.drv’ failed
```
