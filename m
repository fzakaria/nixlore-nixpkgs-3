From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.17.0 -> 1.18.0
Date: Thu, 14 Nov 2019 15:25:59 +0000
Message-ID: <72556.r317039660@nixpkgs.nixlore.dev>
In-Reply-To: <72556@nixpkgs.nixlore.dev>
References: <72556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72556#pullrequestreview-317039660
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I got a failure while building `dmd`

Result of `nix-review pr 72556` [1](https://github.com/Mic92/nix-review)

  7 package failed to build:
- Literate
  - dmd
  - dtools
  - dub
  - gtkd
  - onedrive
  - tilix

  2 package were build:
- ldc
  - rund
