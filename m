From: "vimlinuz" <vimlinuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vague-gtk-theme: init at 0-unstable-2026-07-10
Date: Thu, 31 Dec 2026 11:28:29 +0000
Message-ID: <609789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609789
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112829.j3pqUB_wc3G6CMf6rARAGQC2-8nM-x-_NncPL2UF1YM@z>

Packages [Vague](https://github.com/vague-theme/vague-gtk), a dark GTK theme, including both high-DPI Xfwm4 variants.

## Things done

- [x] Built on x86_64-linux and compared installed theme directories with upstream using `diff`.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy). OpenAI Codex (GPT-6) assisted with packaging, verification, and this summary.

No visual testing. GTK 2 remains unverified because upstream lacks `gtkrc`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609789
base-commit: eb07da658c244084cdfddba6bd0a5441d4396d73
