From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coredns: 005 -> 010
Date: Thu, 07 Dec 2017 12:27:03 +0000
Message-ID: <28709.c349952878@nixpkgs.nixlore.dev>
In-Reply-To: <28709@nixpkgs.nixlore.dev>
References: <28709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28709#issuecomment-349952878
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rushmorem are you still planning to working on this?

There are a few newer versions available as well.

---

Since a few days the current stable and unstable version (both 005) fail to build since the upstream tag seems to have been changed/updated:
```
output path ‘/nix/store/vmddnwl6109inzmx8l45ddx92gi57bdl-source’ has r:sha256 hash ‘15q8l4apspaw1xbbb9j1d8s2cc5zrgycan6iq597ga9m0vyf7wiw’ when ‘11wvy3xp9in5ny6h7hp24dq6asc013vrwc6bqiky83dlzasjwkf6’ was expected
```
(`nix-build --no-out-link '<nixpkgs>' -A coredns`)

It would be great to either update, remove or at least resolve this issue 😃

(cc'ing the other maintainer @rtreffer)
