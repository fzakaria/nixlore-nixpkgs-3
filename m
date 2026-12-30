From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add FIPS feature for openssl
Date: Wed, 30 Dec 2026 06:53:04 +0000
Message-ID: <571493.c8212840443@nixpkgs.nixlore.dev>
In-Reply-To: <571493@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#issuecomment-8212840443
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IDK what's wrong with GitHub actions recently. nixpkgs-review-gha jobs often get canceled mid-run.

Could someone help running nixpkgs-review, ideally on some different platforms?

```bash
nixpkgs-review pr 571493 --package-regex="openssl_.*"
```

(You may want to provide `GITHUB_TOKEN` to use the CI eval result artifacts.)
