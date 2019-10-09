From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: 2.2.1 -> 2.2.2
Date: Wed, 09 Oct 2019 15:57:49 +0000
Message-ID: <70854.r299521884@nixpkgs.nixlore.dev>
In-Reply-To: <70854@nixpkgs.nixlore.dev>
References: <70854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70854#pullrequestreview-299521884
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while running it, i still got this:

```
[nix-shell:/home/jon/.cache/nix-review/pr-70854]$ ./results/picard/bin/picard
W: 08:34:35,422 /nix/store/msx0qv3cmay9j805cxj1ypxfrixly9qr-picard-2.2.2/lib/python3.7/site-packages/picard/ui/playertoolbar.__init__:98: Internal player: unavailable, cannot import name 'QtMultimedia' from 'PyQt5' (/nix/store/whvma9712dk1csy9lhr158kf13n0wb03-python3.7-PyQt5.sip-4.19.18/lib/python3.7/site-packages/PyQt5/__init__.py)
```
