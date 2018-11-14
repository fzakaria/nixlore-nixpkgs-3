From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Wed, 14 Nov 2018 05:33:03 +0000
Message-ID: <50342.c438543248@nixpkgs.nixlore.dev>
In-Reply-To: <50342@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342#issuecomment-438543248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50342&attempt_id=002068ab-0757-49d7-b603-ded1aacd10e8)

Attempted: opensmtpd

Partial log (click to expand)
```
these paths will be fetched (0.27 MiB download, 0.83 MiB unpacked):
  /nix/store/glgplaqzqf8qgggbyd2rx59sz3gkk3pr-libasr-1.0.2
  /nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2
copying path '/nix/store/glgplaqzqf8qgggbyd2rx59sz3gkk3pr-libasr-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2' from 'https://cache.nixos.org'...
/nix/store/vyv90gc4i8yf5p3bdjihpms3fi0sk9y9-opensmtpd-6.4.0p2
```
