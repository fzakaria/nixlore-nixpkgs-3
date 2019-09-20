From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono-zeroconf: remove broken package
Date: Fri, 20 Sep 2019 12:03:14 +0000
Message-ID: <69149.r291119349@nixpkgs.nixlore.dev>
In-Reply-To: <69149@nixpkgs.nixlore.dev>
References: <69149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69149#pullrequestreview-291119349
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Add an alias in `aliases.nix`.
```
mono-zeroconf = throw "deprecated 2019-09-20: abandoned by upstream."
```
