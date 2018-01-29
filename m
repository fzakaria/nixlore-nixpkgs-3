From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] security.acme: added reload and restart lists for sytemd targets
Date: Mon, 29 Jan 2018 16:01:23 +0000
Message-ID: <34388.c361292496@nixpkgs.nixlore.dev>
In-Reply-To: <34388@nixpkgs.nixlore.dev>
References: <34388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34388#issuecomment-361292496
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ATM i wonder why there is: cert.domain at all. what is the motivation to not just use the attrName as 'domain' key? if no such motivation is there i'd like to rewrite the service and force the attrName to be the domain and get rid of the `domain` mkOption completely.
