From: "goodwillcoding" <goodwillcoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] security update for openssl: 1.0.1l -> 1.0.1m
Date: Sat, 21 Mar 2015 17:47:32 +0000
Message-ID: <6921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6921
X-GitHub-Login: goodwillcoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errata: https://github.com/openssl/openssl/blob/OpenSSL_1_0_1-stable/NEWS

Major changes between OpenSSL 1.0.1l and OpenSSL 1.0.1m [19 Mar 2015]
o Segmentation fault in ASN1_TYPE_cmp fix (CVE-2015-0286)
o ASN.1 structure reuse memory corruption fix (CVE-2015-0287)
o PKCS7 NULL pointer dereferences fix (CVE-2015-0289)
o DoS via reachable assert in SSLv2 servers fix (CVE-2015-0293)
o Use After Free following d2i_ECPrivatekey error fix (CVE-2015-0209)
o X509_to_X509_REQ NULL pointer deref fix (CVE-2015-0288)
o Removed the export ciphers from the DEFAULT ciphers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6921
base-commit: 535018fab829931fff54e539f8fa422bb76cf82a
