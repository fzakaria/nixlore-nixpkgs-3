From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: fix two CVEs
Date: Fri, 01 May 2020 13:22:11 +0000
Message-ID: <86468.c622385756@nixpkgs.nixlore.dev>
In-Reply-To: <86468@nixpkgs.nixlore.dev>
References: <86468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86468#issuecomment-622385756
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built with nixpkgs-review, LGTM.

1 package failed to build:
flashtool
<pre>
builder for '/nix/store/sygvfdclh3hgi51ayv2lrsinj87ywpng-flashtool-0.9.14.0-linux.tar.7z.drv' failed with exit code 1; last 10 log lines:
  ***
  Unfortunately, we cannot download file flashtool-0.9.14.0-linux.tar.7z automatically.
  Please go to http://dfiles.eu/files/n8c1c3pgc to download it yourself, and add it to the Nix store
  using either
    nix-store --add-fixed sha256 flashtool-0.9.14.0-linux.tar.7z
  or
    nix-prefetch-url --type sha256 file:///path/to/flashtool-0.9.14.0-linux.tar.7z

  ***
cannot build derivation '/nix/store/asngzqlmvsni74z9ms0bcbbv8asqask4-flashtool-0.9.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n4gqsih58rhk4i0kc982vl3025vbf1sh-env.drv': 1 dependencies couldn't be built
</pre>

14 packages built:
- ark
- dtrx
- far2l
- fuse-7z-ng
- higan
- hostsblock
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.goland
- jetbrains.idea-community
- jetbrains.idea-ultimate
- kcc
- sweethome3d.furniture-editor
- win-signed-gplpv-drivers
