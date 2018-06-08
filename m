From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiawatha: GitHub -> GitLab, clean-up
Date: Fri, 08 Jun 2018 18:18:49 +0000
Message-ID: <41653.c395845776@nixpkgs.nixlore.dev>
In-Reply-To: <41653@nixpkgs.nixlore.dev>
References: <41653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41653#issuecomment-395845776
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do make this flags:
```
"MBEDTLS_THREADING_PTHREAD MBEDTLS_THREADING_C" enabled
```
default in `mbedtls`?

Seems like a reasonable thing.

`mbedtls` also has test suite written in Perl. Should I enable it. If so, launch tests as postinstall, or make it into a test.
