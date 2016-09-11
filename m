From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RescueTime doesn't work due to SSL CA certificates
Date: Sun, 11 Sep 2016 12:28:35 +0000
Message-ID: <18314.c246177683@nixpkgs.nixlore.dev>
In-Reply-To: <18314@nixpkgs.nixlore.dev>
References: <18314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18314#issuecomment-246177683
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Patch it to find certificates the same as most of other nixpkgs? IIRC it's `/etc/ssl/certs/ca-certificates.crt` and overridable by `$SSL_CERT_FILE`.~~
