From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: Make it build on macOS
Date: Wed, 06 Mar 2019 16:42:57 +0000
Message-ID: <56969.c470181809@nixpkgs.nixlore.dev>
In-Reply-To: <56969@nixpkgs.nixlore.dev>
References: <56969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56969#issuecomment-470181809
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason ofborg fails to build strongswan on darwin. However, I can confirm it builds fine on my mac:

```
$(nix-build -A strongswan)/bin/ipsec --version
Darwin strongSwan U5.7.1/K18.2.0
University of Applied Sciences Rapperswil, Switzerland
See 'ipsec --copyright' for copyright information.
```
