From: "Myzel394" <Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck-app: 1.4.8 -> 1.4.9
Date: Tue, 22 Dec 2026 15:01:00 +0000
Message-ID: <605998.c7955815603@nixpkgs.nixlore.dev>
In-Reply-To: <605998@nixpkgs.nixlore.dev>
References: <605998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605998#issuecomment-7955815603
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605998`
Commit: `03464a006bc812fc652b1d97897732c0670d0cfb`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- deck-app

---

deck-app
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/nnrh79s5qlvr5dmqpqyxjpdb27bjyxjj-Deck.dmg
error: only HFS file systems are supported.
do not know how to unpack source archive /nix/store/nnrh79s5qlvr5dmqpqyxjpdb27bjyxjj-Deck.dmg</pre>
