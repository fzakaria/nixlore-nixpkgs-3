From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ltc_scrypt: init at 1.0
Date: Fri, 05 May 2017 19:29:45 +0000
Message-ID: <25542.c299555281@nixpkgs.nixlore.dev>
In-Reply-To: <25542@nixpkgs.nixlore.dev>
References: <25542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25542#issuecomment-299555281
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's in the PR description and in the commit message: it's a dependency of [`electrum-ltc`](https://github.com/pooler/electrum-ltc/blob/2.6.4.2/setup.py#L44), a Litecoin client.
