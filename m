From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] godot_4_8: init at 4.8-stable
Date: Thu, 17 Dec 2026 15:13:32 +0000
Message-ID: <603384.c7810503304@nixpkgs.nixlore.dev>
In-Reply-To: <603384@nixpkgs.nixlore.dev>
References: <603384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603384#issuecomment-7810503304
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603384 --tests`
Commit: `c01b8ae53aa7be11482c00000dc0158b45ca0a20`

---
### `x86_64-linux`

  ✅ 16 tests built:

- godotPackages_4_8.export-template-mono.tests.version
- godotPackages_4_8.export-template.tests.version
- godot_4_8-mono.tests.sdk-override.version (godotPackages_4_8.godot-mono.tests.sdk-override.version)
- godot_4_8-mono.tests.sdk-override.export-runs (godotPackages_4_8.godot-mono.tests.sdk-override.export-runs)
- godot_4_8-mono.tests.unwrapped.export-runs (godotPackages_4_8.godot-mono.tests.unwrapped.export-runs)
- godot_4_8-mono.tests.unwrapped.sdk-override.export-bin-runs (godotPackages_4_8.godot-mono.tests.unwrapped.sdk-override.export-bin-runs)
- godot_4_8-mono.tests.unwrapped.sdk-override.export-runs (godotPackages_4_8.godot-mono.tests.unwrapped.sdk-override.export-runs)
- godot_4_8-mono.tests.unwrapped.version (godot_4_8-mono.tests.unwrapped.sdk-override.version)
- godot_4_8-mono.tests.version (godotPackages_4_8.godot-mono.tests.version)
- godot_4_8.tests.export-bin-runs (godotPackages_4_8.godot.tests.export-bin-runs)
- godot_4_8.tests.export-runs (godotPackages_4_8.godot.tests.export-runs)
- godot_4_8.tests.version (godotPackages_4_8.godot.tests.version)
- godot_4_8-mono.tests.export-bin-runs (godotPackages_4_8.godot-mono.tests.export-bin-runs)
- godot_4_8-mono.tests.export-runs (godotPackages_4_8.godot-mono.tests.export-runs)
- godot_4_8-mono.tests.unwrapped.export-bin-runs (godotPackages_4_8.godot-mono.tests.unwrapped.export-bin-runs)
- godot_4_8-mono.tests.sdk-override.export-bin-runs (godotPackages_4_8.godot-mono.tests.sdk-override.export-bin-runs)

  ✅ 6 packages built:

- godot_4_8-export-templates-bin (godotPackages_4_8.export-templates-bin)
- godotPackages_4_8.export-templates-mono-bin
- godotPackages_4_8.export-template-mono
- godotPackages_4_8.export-template
- godot_4_8 (godotPackages_4_8.godot)
- godot_4_8-mono (godotPackages_4_8.godot-mono)
