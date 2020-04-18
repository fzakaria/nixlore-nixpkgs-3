From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeWrapper --add-flags only prepends flags
Date: Sat, 18 Apr 2020 19:12:48 +0000
Message-ID: <85510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85510
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short: in `makeWrapper`, `--add-flags` adds the given flags before any user given flags, if I understand correctly. It would be great if this could be altered, because some programs only take into account the first occurrence of an option (e.g., rofi). So, if the wrapper has added some flags, it's impossible for the user to override those flags.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85510
