From: "epage" <epage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support `programs.bash.promptInit`
Date: Mon, 18 Nov 2019 17:09:35 +0000
Message-ID: <73698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73698
X-GitHub-Login: epage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS provides `programs.bash.promptInit` which just gets put in the interactive shell

See https://github.com/NixOS/nixpkgs/blob/release-19.09/nixos/modules/programs/bash/bash.nix#L153

but has the advantage of being able to be compose with other bash configuration because of the implicit set merging.  In contrast, I can't have two files that populate `programs.bash.initExtra`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73698
