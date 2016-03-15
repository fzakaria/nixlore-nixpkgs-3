From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation: rewrite Python
Date: Tue, 15 Mar 2016 00:17:42 +0000
Message-ID: <13700.c196582790@nixpkgs.nixlore.dev>
In-Reply-To: <13700@nixpkgs.nixlore.dev>
References: <13700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13700#issuecomment-196582790
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @edolstra perhaps our documentation-building process could invoke pandoc and auto-convert markdown to docbook prior to the final doc generation? It seems fairly easy to encode that logic in nix.
