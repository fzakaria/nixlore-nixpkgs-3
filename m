From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tiny Mouse Cursor in with HiDPI screen in clion/intellij/...
Date: Sun, 02 Sep 2018 10:23:39 +0000
Message-ID: <45942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45942
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using the current unstable package for clion (same happend with intellij), the mouse cursor becomes tiny when hovering over the clion window. 

This seems to be a packaging issue because it does not occur when I download the clion archive directly from jetbrains, unpack & run it.

See the videos in the following file, screenshots hide the cursor unfortunately:

[clion.zip](https://github.com/NixOS/nixpkgs/files/2343185/clion.zip)

This was also reported to jetbrains, see [IDEA-186602](https://youtrack.jetbrains.com/issue/IDEA-186602).

### Steps to reproduce

* In Gnome, Start clion/intellij on a HiDPI screen with "200%" scaling enabled: 
    ![display-settings](https://user-images.githubusercontent.com/339354/44954888-213b2e00-aeaa-11e8-9216-72ab842b534d.png)

* Move cursor into the opened window

=> The cursor changes to a tiny size. Basically, it looks as if the scaling was not effective inside of that window. 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.19, NixOS, 18.03.133185.a960b87ac21 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133185.a960b87ac21, nixos-18.03-18.03, nixos-unstable-18.09pre150708.083220867c7"`
 - channels(peter): `"nixos-18.03.133185.a960b87ac21, nixos-unstable-18.09pre150708.083220867c7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45942
