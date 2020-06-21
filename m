From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreswan: 3.31 -> 3.32
Date: Sun, 21 Jun 2020 12:48:43 +0000
Message-ID: <88098.r434498680@nixpkgs.nixlore.dev>
In-Reply-To: <88098@nixpkgs.nixlore.dev>
References: <88098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88098#pullrequestreview-434498680
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM:

Result of `nixpkgs-review pr 88098` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:
- hash-slinger

  1 package built:
- libreswan

As mentioned already, `hash-slinger` fails because it has `unbound` as a transitive dependency, which is marked as broken.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
