From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add FIPS feature for openssl
Date: Wed, 30 Dec 2026 15:42:25 +0000
Message-ID: <571493.c8226098162@nixpkgs.nixlore.dev>
In-Reply-To: <571493@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#issuecomment-8226098162
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230154225.glLc2L69PYi4dYMvL1PtwpsuM3r0iq9xoGpYcwTB3mQ@z>

edit: ran on x86-64_linux. I have an aarch64-linux box, I can probably get that set up again by this weekend for testing.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571493 --package-regex openssl_.*`
Commit: `0be67cc8aac0942aac9319d9945cc281b240c0d3`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- openssl_4_1_fips

  ✅ 3 packages built:

- openssl_3_5
- openssl_3_5_fips
- openssl_4_1

---

openssl_4_1_fips
<pre>making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/d2i_OSSL_TARGETS.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/BIO_next.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/ESS_SIGNING_CERT_V2_it.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/X509V3_set_issuer_pkey.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/X509_CRL_add0_revoked.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/OCSP_CERTSTATUS_new.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/BIO_closesocket.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/EVP_SIGNATURE_has_message_update.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/ASN1_STREAM_ARG.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/X509_NAME_get_index_by_OBJ.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/EVP_aria_192_gcm.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/ASN1_STRING_dup.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/EVP_Cipher.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/CRYPTO_mem_leaks.3ssl.gz
making symlink relative: /nix/store/vq8zi97y7wbjb74qfm1bm63csni2f6y7-openssl-4.1.1-man/share/man/man3/BIO_meth_get_read.3ssl.gz
fixupPhase completed in 32 seconds
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
SHA256(stdin)= 9461c9bef6afe612c806f8d5ff7f022eeb3b44a06173afc46aa9b738b72d0a9e
FIPS provider should have rejected MD5</pre>
