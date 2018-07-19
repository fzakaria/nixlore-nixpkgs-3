From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: make it possible / document how to override steamrt dependencies
Date: Thu, 19 Jul 2018 03:37:28 +0000
Message-ID: <32881.c406144436@nixpkgs.nixlore.dev>
In-Reply-To: <32881@nixpkgs.nixlore.dev>
References: <32881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32881#issuecomment-406144436
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I run `steam-run bash` first, I get this strange error:
```
~/.steam/steam/steamapps/common/Dead Cells $ steam-run bash
bash-4.4$ /run/current-system/sw/bin/steam-run ./deadcells.sh
/nix/store/28xgy33kx88zhqsamwnwjvhz76f5w2ik-chrootenv: symbol lookup error: /nix/store/28xgy33kx88zhqsamwnwjvhz76f5w2ik-chrootenv: undefined symbol: g_strv_contains
bash-4.4$ 
```
