From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdarcs: add SSL_CERT_FILE environment variable
Date: Wed, 26 Apr 2017 22:42:12 +0000
Message-ID: <25251.c297562153@nixpkgs.nixlore.dev>
In-Reply-To: <25251@nixpkgs.nixlore.dev>
References: <25251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25251#issuecomment-297562153
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_SSL_CERT_FILE` is patched into our `openssl`, but its purpose is to avoid clashing with host tools using host certificate chain. Seems irrelevant for within builds.
