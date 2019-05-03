From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.42.76.54 -> 8.44.0.40
Date: Fri, 03 May 2019 15:03:14 +0000
Message-ID: <60862.r233519025@nixpkgs.nixlore.dev>
In-Reply-To: <60862@nixpkgs.nixlore.dev>
References: <60862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60862#pullrequestreview-233519025
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good, but the desktop file no longer has anything that matches `/usr/share` so can drop
`--replace /usr/share/ $out/share/` in `postFixup`?
