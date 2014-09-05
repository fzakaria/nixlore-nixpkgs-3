From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish (shell) complaining about missing browsers (links2, links, lynx, w3m)
Date: Fri, 05 Sep 2014 20:43:27 +0000
Message-ID: <3981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3981
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did the following:

``` bash
nix-env -i fish
fish
help
```

And it complains:

```
/run/current-system/sw/bin/xdg-open: Zeile 455: links2: Kommando nicht gefunden.
/run/current-system/sw/bin/xdg-open: Zeile 455: links: Kommando nicht gefunden.
/run/current-system/sw/bin/xdg-open: Zeile 455: lynx: Kommando nicht gefunden.
/run/current-system/sw/bin/xdg-open: Zeile 455: w3m: Kommando nicht gefunden.
xdg-open: no method available for opening 'file:///nix/store/wl1pzgr95gwsylczswsw3zvlxj97wsn3-fish-2.1.0/share/doc/fish/index.html'
```

Maybe there are some runtime dependencies missing here?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3981
