From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do these errors differ in nix-env and nix-shell?
Date: Thu, 12 Mar 2015 07:16:45 +0000
Message-ID: <6769.c78433895@nixpkgs.nixlore.dev>
In-Reply-To: <6769@nixpkgs.nixlore.dev>
References: <6769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6769#issuecomment-78433895
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, if I first collect garbage and then run `installPhase` in `nix-shell`, I get:

```
make[1]: Entering directory `/run/user/1000/tmpdir/cups-filters-1.0.61'
 /nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/mkdir -p '/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61/lib'
/nix/store/rgmby7y1kyxac8r7d7c50q2w7hxms3b2-coreutils-8.23/bin/mkdir: cannot create directory '/nix/store/x82fh6dc3ybh4xzfizvkdg6w15wknfcm-cups-filters-1.0.61': Permission denied
```
