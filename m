From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.1.22 -> 5.1.24
Date: Sun, 23 Jul 2017 23:06:38 +0000
Message-ID: <27596.r51654764@nixpkgs.nixlore.dev>
In-Reply-To: <27596@nixpkgs.nixlore.dev>
References: <27596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27596#pullrequestreview-51654764
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd remove that comment and check against the virtualbox NixOS tests. As for the extension pack, I think it should be enough to just check whether the hash is correct and if it's building.
