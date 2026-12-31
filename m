From: "vimlinuz" <vimlinuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaziPlugins.vague: init at 0-unstable-2026-07-23
Date: Thu, 31 Dec 2026 12:05:52 +0000
Message-ID: <609800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609800
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [Vague flavor for Yazi](https://github.com/vague-theme/vague.yazi) as `yaziPlugins.vague`.

## Things done

- [x] Built on x86_64-linux, compared the output with upstream using `diff`, and verified with `strace` and terminal output that Yazi 26.9.1 loaded the flavor and rendered its colors.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy). OpenAI Codex (GPT-6) assisted with packaging, verification, and this summary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609800
base-commit: f757402e8e788b1244ece4473d52876e97bb2e1f
