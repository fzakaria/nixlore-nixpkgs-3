From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 2.39.6 -> 2.50.20
Date: Sat, 26 Dec 2026 08:45:52 +0000
Message-ID: <607452.c8088969291@nixpkgs.nixlore.dev>
In-Reply-To: <607452@nixpkgs.nixlore.dev>
References: <607452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607452#issuecomment-8088969291
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607452`
Commit: `4b64606e81c8892c20b1e688e71368749765210c`

---
### `x86_64-linux`

  ✅ 1 package built:

- n8n

---
### `aarch64-linux`

  ✅ 1 package built:

- n8n

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- n8n

---

n8n
<pre>@n8n/vitest-config:build: cache miss, executing 3b63aacce40be7c7
@n8n/typeorm:build: [WARN] This project is configured to use 12.4.2 of pnpm. Your current pnpm is v12.9.0
@n8n/vitest-config:build: [WARN] This project is configured to use 12.4.2 of pnpm. Your current pnpm is v12.9.0
@n8n/typeorm:build: [WARN] This project is configured to use 12.4.2 of pnpm. Your current pnpm is v12.9.0
@n8n/vitest-config:build: /nix/var/nix/builds/nix-35473-4073980828/source/packages/@n8n/vitest-config/node_modules/.bin/tsc: line 30: sed: command not found
@n8n/vitest-config:build: /nix/var/nix/builds/nix-35473-4073980828/source/packages/@n8n/vitest-config/node_modules/.bin/tsc: line 50: cd: : No such file or directory
@n8n/vitest-config:build: [ELIFECYCLE] Command failed with exit code 1.
@n8n/typeorm:build: [ELIFECYCLE] Command failed with signal SIGINT.
@n8n/typeorm:build: [ELIFECYCLE] Command failed with signal SIGINT.
@n8n/vitest-config#build:  ERROR  command (/nix/var/nix/builds/nix-35473-4073980828/source/packages/@n8n/vitest-config) /nix/store/dmqy1d5f7134blpj1gssbw4lya2f1aaf-pnpm-12.9.0/bin/pnpm run build exited (1)

 Tasks:    0 successful, 2 total
Cached:    0 cached, 2 total
  Time:    2.448s
Failed:    @n8n/vitest-config#build

    ...Finishing writing to cache...
&gt;   ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)
[ELIFECYCLE] Command failed with exit code 1.</pre>
