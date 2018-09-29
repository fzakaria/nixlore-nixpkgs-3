From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [18.09] flatpak: 0.99.3 -> 1.0.2 (cherry-picked from master)
Date: Sat, 29 Sep 2018 11:39:31 +0000
Message-ID: <47515.c425638463@nixpkgs.nixlore.dev>
In-Reply-To: <47515@nixpkgs.nixlore.dev>
References: <47515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47515#issuecomment-425638463
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly because something is messed up in my user config of flatpak, I cannot currently do `flatpak update` on NixOS 18.09:
```console
$ flatpak update
error: While opening repository /home/alexey/.local/share/flatpak/repo: min-free-space-percent and min-free-space-size are mutually exclusive
```

I hope this is fixed in Flatpak 1.0.2: https://github.com/ostreedev/ostree/pull/1685
