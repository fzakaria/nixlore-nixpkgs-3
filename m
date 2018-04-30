From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: 3.17.11 -> 3.18.3
Date: Mon, 30 Apr 2018 16:37:35 +0000
Message-ID: <39625.c385454892@nixpkgs.nixlore.dev>
In-Reply-To: <39625@nixpkgs.nixlore.dev>
References: <39625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39625#issuecomment-385454892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39625&attempt_id=46741797-a74e-4ac6-a73d-f64c3633ee52)

Attempted: hplip, hplip_3_16_11

The following builds were skipped because they don't evaluate on x86_64-linux: hplipWithPlugin, hplipWithPlugin_3_16_11

Partial log (click to expand)
```
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (16.17 MiB download, 37.83 MiB unpacked):
  /nix/store/5j6v139sfz3b6a5yf1pnh8hgp64gvc2s-hplip-3.16.11
  /nix/store/w87nvx394wd9bih4l6kky2mm9x5zrrsq-python2.7-PyQt-x11-gpl-4.12
copying path '/nix/store/w87nvx394wd9bih4l6kky2mm9x5zrrsq-python2.7-PyQt-x11-gpl-4.12' from 'https://cache.nixos.org'...
copying path '/nix/store/5j6v139sfz3b6a5yf1pnh8hgp64gvc2s-hplip-3.16.11' from 'https://cache.nixos.org'...
/nix/store/07rsrzbwk6n80r0ak0pnrwcicr47ixm4-hplip-3.18.3
/nix/store/5j6v139sfz3b6a5yf1pnh8hgp64gvc2s-hplip-3.16.11
```
