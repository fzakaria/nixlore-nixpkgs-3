From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild documentation doesn't mention all CLI options
Date: Thu, 07 Jul 2016 09:19:20 +0000
Message-ID: <16770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16770
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The nixos-rebuild script has some undocumented options, such as "--repair" (does not appear in the man page). The actual flags can be viewed with `$EDITOR $(command -v nixos-rebuild)`.
## Technical details
- System: NixOS 16.03 and 16.09(unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16770
