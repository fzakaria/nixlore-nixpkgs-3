From: "x3ng" <x3ng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] throne: provide GSettings runtime dependencies for system proxy
Date: Sat, 26 Dec 2026 10:58:38 +0000
Message-ID: <607598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607598
X-GitHub-Login: x3ng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Throne fails to configure the system proxy when it cannot find `gsettings` or the `org.gnome.system.proxy` schema.

Assisted-by: OpenCode (OpenAI GPT-6.3 Astra) — code and testing.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607598
base-commit: ff1c026d7ddf3edc9bbff6a5c40106dcd28d130f
