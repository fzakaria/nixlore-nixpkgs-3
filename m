From: "pirboazo" <pirboazo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: synergy-1-8.8 : broken after upgrade 2003
Date: Sat, 25 Apr 2020 11:10:16 +0000
Message-ID: <85995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85995
X-GitHub-Login: pirboazo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
**issue desrcription**
synergy no longer works after upgrade to 20.03.
Work with Nixos 19.09


**Notify maintainers**
@aszlig , @Enzime 

**Metadata**
After rollback it's work.
19.09
> nix-shell -p nix-info --run "nix-info -m"
> these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
>   /nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev
> copying path '/nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
>  - system: `"x86_64-linux"`
>  - host os: `Linux 4.19.115, NixOS, 19.09.2407.b67bc34d4e3 (Loris)`
>  - multi-user?: `yes`
>  - sandbox: `yes`
>  - version: `nix-env (Nix) 2.3.3`
>  - channels(pboizot): `""`
>  - channels(pierre): `"nixpkgs-20.03pre204216.cc6cf0a96a6"`
>  - channels(root): `"nixos-20.03.1422.1e90c46c2d9"`
>  - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
> 

20.03
>nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.03.1422.1e90c46c2d9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(pboizot): `""`
 - channels(pierre): `"nixpkgs-20.03pre204216.cc6cf0a96a6"`
 - channels(root): `"nixos-20.03.1422.1e90c46c2d9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

How cani help to find issue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85995
