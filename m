From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go get x509: failed to load system roots and no roots provided
Date: Sun, 17 Jan 2016 17:15:55 +0000
Message-ID: <10875.c172354259@nixpkgs.nixlore.dev>
In-Reply-To: <10875@nixpkgs.nixlore.dev>
References: <10875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10875#issuecomment-172354259
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix profile sets the SSL_CERT_FILE environment variable but go doesn't seem to take that into account.
