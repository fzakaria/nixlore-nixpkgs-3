From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: 1.0.41 -> 1.0.42
Date: Sat, 02 Jan 2027 04:08:42 +0000
Message-ID: <601721.c8298484548@nixpkgs.nixlore.dev>
In-Reply-To: <601721@nixpkgs.nixlore.dev>
References: <601721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601721#issuecomment-8298484548
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`13a455c`](https://github.com/Defelo/nixpkgs-review-gha/commit/13a455c5d5b9f4dca3a5365f74a49aebaf5c7e49))

Command: `nixpkgs-review pr 601721`
Commit: [`62d2561c7ffbbc2217062e011a01ab1166f71c96`](https://github.com/NixOS/nixpkgs/commit/62d2561c7ffbbc2217062e011a01ab1166f71c96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62d2561c7ffbbc2217062e011a01ab1166f71c96..pull/601721/head))
Merge: [`400f353f698aa6aa50cf995df5c75160a7cfbadc`](https://github.com/NixOS/nixpkgs/commit/400f353f698aa6aa50cf995df5c75160a7cfbadc)

Triggered by @iamanaws (78835633)
Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/53243682260/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 3 packages built:

- nixpkgs-manual
- wabt
- diffoscope

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- diffoscope
:white_check_mark: 2 packages built:

- nixpkgs-manual
- wabt
