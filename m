From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-agent: 0.1.6 -> 0.2.0
Date: Mon, 21 Dec 2026 09:46:08 +0000
Message-ID: <605248.c7908074083@nixpkgs.nixlore.dev>
In-Reply-To: <605248@nixpkgs.nixlore.dev>
References: <605248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605248#issuecomment-7908074083
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221094608.jzetdvsnNIHUTm5pP__toCYBgAd3oJ1ciEXyAs8Gwbg@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605248`
Commit: `02435ac1b02bc84366dcc12bed7ce0b55125a7f1`

---
### `x86_64-linux`

  ✅ 1 package built:

- yubikey-agent

---
### `aarch64-darwin`

  ✅ 1 package built:

- yubikey-agent

`internal/piv` is vendored piv-go under Apache-2.0, so `meta.license` should probably be `[ bsd3 asl20 ]`.

Review assisted by OpenCode 2 and Claude Opus 5.5.
