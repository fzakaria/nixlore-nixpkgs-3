From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rssguard: 5.3.0 -> 5.3.1, add xmpp, fix tests
Date: Sat, 19 Dec 2026 20:45:03 +0000
Message-ID: <604756.c7874411179@nixpkgs.nixlore.dev>
In-Reply-To: <604756@nixpkgs.nixlore.dev>
References: <604756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604756#issuecomment-7874411179
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604756 --extra-nixpkgs-config '{
  packageOverrides = pkgs: {
    rssguard-xmpp = pkgs.rssguard.override { withXmpp = true; };
  };
}' --package rssguard --package rssguard-xmpp`
Commit: `13ca26886ea3d757c558af1ca6a357d862fc55f4`

---
### `x86_64-linux`

  ✅ 2 packages built:

- rssguard
- rssguard-xmpp
