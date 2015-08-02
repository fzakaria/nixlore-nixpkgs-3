From: "l-margiela" <l-margiela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: screenFetch cannot launch grep
Date: Sun, 02 Aug 2015 13:31:49 +0000
Message-ID: <9088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9088
X-GitHub-Login: l-margiela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried to run `screenfetch` this error occurs:
`[[ ! ]] /nix/store/g9s815hpbklkf38lqksqml1ahyhw0g3h-screenFetch-2015-04-20/bin/.screenfetch-wrapped: line 1905: grep: command not found`

How to reproduce:

```
# nix-env -i screenFetch
# nixos-rebuild switch
$ screenfetch
```

NixOS version: `15.07pre66213.9d5508d (Dingo)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9088
