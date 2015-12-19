From: "geraldus" <geraldus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to download 8.57.zip
Date: Sat, 19 Dec 2015 11:41:46 +0000
Message-ID: <11828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11828
X-GitHub-Login: geraldus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Nix channel is 15.09, few days ago I tried to upgrade and it failed with following error message:

```
building path(s) ‘/nix/store/h5hjj8j65xjwmvjxn3blmlmbsixf70py-users-groups.json’
building path(s) ‘/nix/store/mwlwlviwfxh0c975bg30abkkk32a58zx-sshd.pam’
building path(s) ‘/nix/store/1yfxw6jpafj09crx3995q7rj1g66j101-su.pam’
building path(s) ‘/nix/store/cisnhl5qkyylpd86hg9wcql2w9r6l426-systemd-user.pam’
fetching path ‘/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27’...
fetching path ‘/nix/store/licdp919lccc8c6jc7ij7qasjg3k77ya-kdelibs-4.14.10’...
fetching path ‘/nix/store/rsrx9hn9d165b807d0ll7rbww79j3ryw-qttools-5.4.2’...
building path(s) ‘/nix/store/svf8rimp9fcfr6jq17f65wvzyw3vlr7l-8.57.zip’

*** Downloading ‘https://cache.nixos.org/nar/05hng7qvzxzxrlf44vj1xdf4s9z7xqbyr9w6jgb3ryjg1vrmdrjq.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/0mdm2ssw4wik0ywcbwcwcrl82rvwa5rd-grub-2.x-2015-07-27’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1819x8k0ghamxwkxd8fv83jvznl3829i18ghy9i98p6f9d4l2vsb.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/rsrx9hn9d165b807d0ll7rbww79j3ryw-qttools-5.4.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/1fbv4f0pbpvm3jlpfj6zjcccgn6vjrxs97n9f4rsn0f956sr3wyr.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/licdp919lccc8c6jc7ij7qasjg3k77ya-kdelibs-4.14.10’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
trying http://signond.accounts-sso.googlecode.com/archive/8.57.zip
  0 2982k    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
 10 2982k   10  305k    0     0   203k      0  0:00:14  0:00:01  0:00:13  203kcurl: (22) The requested URL returned error: 404 Not Found
error: cannot download 8.57.zip from any mirror
builder for ‘/nix/store/w88ffsl0r2gal3kyr2nyqax9dwljx8mp-8.57.zip.drv’ failed with exit code 1
building path(s) ‘/nix/store/axx49mkwqi7pj759a6hibbnzn15hl4qd-Archive-Zip-1.16.tar.gz’
cannot build derivation ‘/nix/store/lwwaqfhrzac1fw1k27mqmsnvb1ij4qp6-signon-8.57.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/khsqs8nk97sdmbigq217v426y8j10fbg-kaccounts-integration-15.04.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/y65609k9z21hp11caw2wc06zml0bhky8-ktp-accounts-kcm-15.04.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/h30izbl0bjqa7icb8arxryyzw9jpmdg4-ktp-auth-handler-15.04.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/vf5jknfyv00zix67qmcj7f9fzhzmrg7p-signon-kwallet-extension-15.04.3.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/k862dvvw33qrvdgh7n1wymqwali2mrgn-NVIDIA-Linux-x86_64-352.55-no-compat32.run’
cannot build derivation ‘/nix/store/3xxircqi4g5z5wfc61l5bfavprycab4g-system-path.drv’: 1 dependencies couldn't be built
killing process 1984
killing process 1975
killing process 1986
building path(s) ‘/nix/store/5jn0zcz0xzsyknysydlj2vp6zpvgsc46-unit-acpid.service’
building path(s) ‘/nix/store/yqs0wn9hpiw1jrckxr71acv0xr0iww2g-unit-all-containers.service’
building path(s) ‘/nix/store/ij257yvgk97igm4jf4jych4bvbdsjph6-unit-alsa-store.service’
cannot build derivation ‘/nix/store/2qy4b9gpw1awmn2d7hgvhp7641mss383-nixos-15.09.784.7b85b8a.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2qy4b9gpw1awmn2d7hgvhp7641mss383-nixos-15.09.784.7b85b8a.drv’ failed
```

Please help resolving this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11828
