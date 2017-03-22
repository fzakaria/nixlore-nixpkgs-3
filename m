From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git, curl, openssl: Refactor $NIX_SSL_CERT_FILE handling
Date: Wed, 22 Mar 2017 13:46:35 +0000
Message-ID: <24203.c288402687@nixpkgs.nixlore.dev>
In-Reply-To: <24203@nixpkgs.nixlore.dev>
References: <24203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24203#issuecomment-288402687
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @shlevy :-).

Would you mind reviewing this on darwin, when hydra is ready ? Especially check that it does not introduce a regression for #23723. I have no darwin machine at hand.

PS: Is there a way to add regression tests for stuff like #23723 ?
