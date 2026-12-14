From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: add options for entry naming and date format
Date: Mon, 14 Dec 2026 10:22:27 +0000
Message-ID: <516959.c7695338799@nixpkgs.nixlore.dev>
In-Reply-To: <516959@nixpkgs.nixlore.dev>
References: <516959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516959#issuecomment-7695338799
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 516959 --package nixosTests.systemd-boot.entryFormattingWithPrefixAndDistroName --package nixosTests.systemd-boot.entryFormattingWithPrefixWithoutDistroName --package nixosTests.systemd-boot.entryFormattingWithSpecialCharacters --package nixosTests.systemd-boot.entryFormattingWithDistroName --package nixosTests.systemd-boot.entryFormattingWithoutDistroName --package nixosTests.systemd-boot.dateFormat`
Commit: [`e2df40ed4ce5b8676b57ea3481fd0f0ce472a3e1`](https://github.com/NixOS/nixpkgs/commit/e2df40ed4ce5b8676b57ea3481fd0f0ce472a3e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2df40ed4ce5b8676b57ea3481fd0f0ce472a3e1..pull/516959/head))
Merge: [`8de6f0d5b8103f2b9d430c3ea09e1d2f5f80a74c`](https://github.com/NixOS/nixpkgs/commit/8de6f0d5b8103f2b9d430c3ea09e1d2f5f80a74c)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/49263214920/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 6 tests built:

- nixosTests.systemd-boot.entryFormattingWithDistroName
- nixosTests.systemd-boot.dateFormat
- nixosTests.systemd-boot.entryFormattingWithPrefixAndDistroName
- nixosTests.systemd-boot.entryFormattingWithPrefixWithoutDistroName
- nixosTests.systemd-boot.entryFormattingWithSpecialCharacters
- nixosTests.systemd-boot.entryFormattingWithoutDistroName

---
### `aarch64-linux`

  :grey_question: 6 packages not supported on this runner:

- nixosTests.systemd-boot.entryFormattingWithPrefixAndDistroName
- nixosTests.systemd-boot.entryFormattingWithDistroName
- nixosTests.systemd-boot.dateFormat
- nixosTests.systemd-boot.entryFormattingWithPrefixWithoutDistroName
- nixosTests.systemd-boot.entryFormattingWithoutDistroName
- nixosTests.systemd-boot.entryFormattingWithSpecialCharacters
