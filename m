From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 268.0.0 -> 281.0.0
Date: Fri, 21 Feb 2020 06:22:13 +0000
Message-ID: <80692.r362419699@nixpkgs.nixlore.dev>
In-Reply-To: <80692@nixpkgs.nixlore.dev>
References: <80692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80692#pullrequestreview-362419699
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hash mismatch in fixed-output derivation '/nix/store/qdckk6fyjz6rvrca1v5wpj1583nb1qns-google-cloud-sdk-281.0.0-linux-x86_64.tar.gz':
  wanted: sha256:182r9lgpks50ihcrkarc5w6l4rfmpdnx825lazamj5j2jsha73xw
  got:    sha256:00ziqr60q1la716c9cy3hjpyq3hiw3m75d4wry6prn5655jw4ph6
cannot build derivation '/nix/store/9l5nkp7lj01r0wd2hdgn5ahid09mmbpq-google-cloud-sdk-281.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q4s7fa9479klpg7a8l0b5yy6xrrfq8g0-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 2 copied (0.1 MiB), 0.0 MiB DL]
error: build of '/nix/store/q4s7fa9479klpg7a8l0b5yy6xrrfq8g0-env.drv' failed
```
