From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use NIX_SSL_CERT_FILE for crypto/x509
Date: Sun, 19 Mar 2017 15:38:47 +0000
Message-ID: <24058.c287624946@nixpkgs.nixlore.dev>
In-Reply-To: <24058@nixpkgs.nixlore.dev>
References: <24058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24058#issuecomment-287624946
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say yes. A single user install only sets `NIX_SSL_CERT_FILE` so go would not use the cert bundle from nixpkgs unlike other tools like curl, git, ...
