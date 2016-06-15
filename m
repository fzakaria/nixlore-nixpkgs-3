From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go get x509: failed to load system roots and no roots provided
Date: Wed, 15 Jun 2016 20:17:24 +0000
Message-ID: <10875.c226306928@nixpkgs.nixlore.dev>
In-Reply-To: <10875@nixpkgs.nixlore.dev>
References: <10875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10875#issuecomment-226306928
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually have a patch to add SSL_CERT_FILE support to go but then decided it was too much work maintaining the patch. If you're interested it's at https://github.com/zimbatm/nixpkgs/commit/e5557a69d808f6532ef541510f4fdd4f6b380003 . Both go 1.4 and 1.5 are supported. I did it before go 1.6 so that would need to be adapted.
