From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: respect NIX_SSL_CERT_FILE, remove 3.5.10 on darwin
Date: Mon, 22 Apr 2019 14:46:05 +0000
Message-ID: <58611.c485438145@nixpkgs.nixlore.dev>
In-Reply-To: <58611@nixpkgs.nixlore.dev>
References: <58611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58611#issuecomment-485438145
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! That seems to work as expected, I also updated the patch to be an actual revert of the upstream commit for clarity.
