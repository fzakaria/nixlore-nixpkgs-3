From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papis: 0.7.5 -> 0.8.1
Date: Thu, 28 Feb 2019 00:49:11 +0000
Message-ID: <56463.c468090896@nixpkgs.nixlore.dev>
In-Reply-To: <56463@nixpkgs.nixlore.dev>
References: <56463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56463#issuecomment-468090896
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

didn't see it was released. As for zsh it would be even better with this in postinstall (tested)
` install -D "scripts/shell_completion/click/papis.zsh" $out/share/zsh/site-functions/_papis`
