From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlykey-cli: disable pythonMetadataCheckPhase to fix build
Date: Sun, 27 Dec 2026 19:31:06 +0000
Message-ID: <607423.c8128641915@nixpkgs.nixlore.dev>
In-Reply-To: <607423@nixpkgs.nixlore.dev>
References: <607423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607423#issuecomment-8128641915
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607423 --extra-nixpkgs-config '{ permittedInsecurePackages = [ "python3.14-ecdsa-0.19.2" ]; }'`
Commit: `d15fa1e297de2e5468ab0b9d78c805f95333cc6f`

---
### `x86_64-linux`

  ✅ 2 packages built:

- onlykey-cli
- onlykey-agent
