From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openconnect: update to version 7.06 and support openssl or gnutls
Date: Thu, 11 Jun 2015 19:01:32 +0000
Message-ID: <8294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8294
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking to enable openconnect's juniper support which was introduced in 7.05: http://www.infradead.org/openconnect/changelog.html

```
+ nix-env --file /home/jchee/packages/nixpkgs -iA openconnect
replacing old ‘openconnect-7.06’
installing ‘openconnect-7.06’
+ openconnect --version
OpenConnect version v7.06
Using OpenSSL. Features present: TPM (OpenSSL ENGINE not present), HOTP software token, TOTP software token, DTLS

+ nix-env --file /home/jchee/packages/nixpkgs -iA openconnect_openssl
replacing old ‘openconnect-7.06’
installing ‘openconnect-7.06’
+ openconnect --version
OpenConnect version v7.06
Using OpenSSL. Features present: TPM (OpenSSL ENGINE not present), HOTP software token, TOTP software token, DTLS

+ nix-env --file /home/jchee/packages/nixpkgs -iA openconnect_gnutls
replacing old ‘openconnect-7.06’
installing ‘openconnect-7.06’
+ openconnect --version
OpenConnect version v7.06
Using GnuTLS. Features present: HOTP software token, TOTP software token, System keys, DTLS
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8294
base-commit: 03e4e3e92a25386ed559e3c4a70782c7f07fa355
