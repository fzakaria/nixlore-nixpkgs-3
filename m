From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: documentation: General advice on handling package name conflicts
Date: Thu, 18 Sep 2025 09:04:41 +0000
Message-ID: <443984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443984
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250918090441.Tn00RzhQpVRKWeQY7qRa8j5B-MqRMDs6rd23VGDVik0@z>

Generally when two unrelated softwares have the same name by coincidence, how to name their packages respectively? There does not seem to be a clear documentation on this.

I encountered this at https://github.com/NixOS/nixpkgs/pull/389345#issuecomment-3091505635.

---

Seems that this issue has effectively become a tracking issue for naming conflicts, so I am adding the tracking label.

Packages with naming conflicts:

- `amber` `amber-lang` `amber-secret` `google-amber`
- `celeste` (dropped in #562439) `celestegame`
- `chatgpt-cli` `kardolus-chatgpt-cli`
- `github-copilot-cli` https://github.com/NixOS/nixpkgs/issues/455655#issuecomment-3447838202
- `lux` `lux-cli`
- `s-tar` `star`
- `vesta` `vesta-viewer`

Unmerged packages with naming conflicts:

- `bonsai` `bonsai-tui` #590588
- `nexus` `matrix-nexus` #589765
- `deepseek-harness-desktop` https://github.com/NixOS/nixpkgs/pull/567080#issuecomment-8163437976

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443984
