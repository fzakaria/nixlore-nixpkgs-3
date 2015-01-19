From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't download cache info from cache.nixos.org
Date: Mon, 19 Jan 2015 14:23:56 +0000
Message-ID: <5349.c70499358@nixpkgs.nixlore.dev>
In-Reply-To: <5349@nixpkgs.nixlore.dev>
References: <5349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5349#issuecomment-70499358
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I did install Nix using the binary tarball. However, that was a while ago. I think it was Nix 1.6. So, if this is a later addition, then I missed it.

> Does openSUSE have `/etc/ssl` or `/etc/pki`?

It does have both. Furthermore, there is `/etc/ssl/ca-bundle.pem`. That file, however, begins with the following deprecation warning:

```
# automatically created by /usr/lib/ca-certificates/update.d/certbundle.run. Do not edit!
#
# Use of this file is deprecated and should only be used as last
# resort by applications that do not support p11-kit or reading /etc/ssl/certs.
# You should avoid hardcoding any paths in applications anyways though. Use
# functions that know the operating system defaults instead:
#
# - openssl: SSL_CTX_set_default_verify_paths()
# - gnutls: gnutls_certificate_set_x509_system_trust(cred)
```
