From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.noXlibs: disable gnome3 support for pinentry
Date: Sat, 06 Apr 2019 05:18:58 +0000
Message-ID: <59051.c480475377@nixpkgs.nixlore.dev>
In-Reply-To: <59051@nixpkgs.nixlore.dev>
References: <59051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59051#issuecomment-480475377
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for nixos-config = `{ environment.noXlibs = true; }` looking at full system closure size:

```
/nix/store/wzsvnkqrd73w1wxk3ygphh6pna443k38-nixos-system-nixos-19.09.git.d521db7                 860.0M
/nix/store/g236lfra3j79rbgm13sxrky8i821fysi-nixos-system-nixos-19.09.git.4e0af5c                 755.0M
```
