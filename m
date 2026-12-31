From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add FIPS feature for openssl
Date: Thu, 31 Dec 2026 04:27:57 +0000
Message-ID: <571493.c8244170065@nixpkgs.nixlore.dev>
In-Reply-To: <571493@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#issuecomment-8244170065
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231042757._CXwlhSgtHiRIzmygjP1MJjs7zZNBWpCcws3azm2DqE@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571493 --package-regex openssl_.*`
Commit: `41996c0b58230ce5d04a9809bc7ae142f70933a6`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- openssl_3_5
- openssl_3_5_fips
- openssl_4_1
- openssl_4_1_fips
```
       > ERROR: 206 tests were run,
       > 1 failed unexpectedly.
       > 38 tests were skipped.
       > ## -------------------------- ##
       > ## testsuite.log was created. ##
       > ## -------------------------- ##
       >
       > Please send `tests/testsuite.log' and all information you think might help:
       >
       >    To: <bug-tar@gnu.org>
       >    Subject: [GNU tar 1.35] testsuite: 155 failed
```
```
155: time: tricky time stamps                        FAILED (time01.at:23)
```
Build log:
[9gm1r018v8xpqi5d92gjmm6jglwxq86q-gnutar-1.35.log](https://github.com/user-attachments/files/37039571/9gm1r018v8xpqi5d92gjmm6jglwxq86q-gnutar-1.35.log)
