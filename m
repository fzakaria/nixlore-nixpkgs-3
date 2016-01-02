From: "rekado" <rekado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "unrar" license is not correct
Date: Sat, 02 Jan 2016 08:47:31 +0000
Message-ID: <12084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12084
X-GitHub-Login: rekado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license in `unrar/default.nix` is declared as GPL2, but the license certainly is not the GPL, it is not even a free software license as it contains this restriction on use:

```
   2. UnRAR source code may be used in any software to handle
      RAR archives without limitations free of charge, but cannot be
      used to develop RAR (WinRAR) compatible archiver and to
      re-create RAR compression algorithm, which is proprietary.
      Distribution of modified UnRAR source code in separate form
      or as a part of other software is permitted, provided that
      full text of this paragraph, starting from "UnRAR source code"
      words, is included in license, or in documentation if license
      is not available, and in source code comments of resulting package.
```

The "unrar" package should thus be marked as non-free.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12084
