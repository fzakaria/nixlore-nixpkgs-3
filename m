From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSSL version problem with multiple packages
Date: Sun, 11 Sep 2016 15:51:06 +0000
Message-ID: <14306.c246187327@nixpkgs.nixlore.dev>
In-Reply-To: <14306@nixpkgs.nixlore.dev>
References: <14306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14306#issuecomment-246187327
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this lies in `SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt`. IIRC older nixpkgs versions required the variable and NixOS defined it, but newer versions default to that path automatically and NixOS no longer defines the variable.
