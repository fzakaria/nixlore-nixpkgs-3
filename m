From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.'@captainsafia/legit': init at 2.0.1
Date: Mon, 13 Mar 2017 20:55:35 +0000
Message-ID: <23509.c286240823@nixpkgs.nixlore.dev>
In-Reply-To: <23509@nixpkgs.nixlore.dev>
References: <23509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23509#issuecomment-286240823
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 when I run `nix-build -A legit` on my local checkout of my `nixpkgs` fork, it seems to work perfectly:

```
→ ./result/bin/legit list
agpl-3.0
apache-2.0
bsd-2-clause
bsd-3-clause
epl-1.0
gpl-2.0
gpl-3.0
lgpl-2.1
lgpl-3.0
mit
mpl-2.0
unlicense
```

am I missing something?
