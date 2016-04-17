From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Sun, 17 Apr 2016 17:46:53 +0000
Message-ID: <14671.c211068840@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-211068840
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can also create an additional package of [caddyext](https://github.com/caddyserver/caddyext) and use it as caddy buildInputs.

but i see 2 problems:
- the hash of the addon source is not checked
- reproducible builds are impossible since the source of the addons change over time
