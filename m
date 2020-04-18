From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: 4.0.4 -> 5.1.1
Date: Sat, 18 Apr 2020 11:06:19 +0000
Message-ID: <85458.c615842514@nixpkgs.nixlore.dev>
In-Reply-To: <85458@nixpkgs.nixlore.dev>
References: <85458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85458#issuecomment-615842514
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I think that would be a good/easy solution for this case (alternatively wait until #84442 is merged - but that might take a few days).

(Edit: Or in theory this might be fine to merge into `staging-next` as it's a leaf package and therefore shouldn't destabilize `staging-next`, but I assume we usually want to merge fixes only into that branch.)
