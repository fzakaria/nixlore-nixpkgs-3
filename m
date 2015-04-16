From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7.9 urlopen error [SSL: CERTIFICATE_VERIFY_FAILED]
Date: Thu, 16 Apr 2015 17:37:01 +0000
Message-ID: <7124.c93792969@nixpkgs.nixlore.dev>
In-Reply-To: <7124@nixpkgs.nixlore.dev>
References: <7124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7124#issuecomment-93792969
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre what happens if you do `export SSL_CERT_FILE = ~/.nix-profile/etc/ca-bundle.crt`
