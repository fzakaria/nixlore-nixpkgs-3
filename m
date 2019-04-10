From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.appindicator: 23.1 -> 28
Date: Wed, 10 Apr 2019 02:52:01 +0000
Message-ID: <59239.r224739586@nixpkgs.nixlore.dev>
In-Reply-To: <59239@nixpkgs.nixlore.dev>
References: <59239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59239#pullrequestreview-224739586
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you set `platforms` in `meta` like?

```
platforms = gnome3.gnome-shell.meta.platforms;
```

Also `GNOME 3.32` is in `staging-next` so I'll merge this there. 
(no need to change base, I'll merge manually)
