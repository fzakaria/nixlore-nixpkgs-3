From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Sat, 13 Apr 2019 19:54:02 +0000
Message-ID: <56040.c482874125@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-482874125
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, correction: it _is_ in `/run/current-system`, I just failed to use `find` with `-L`. But not in `/run/booted-system`.
