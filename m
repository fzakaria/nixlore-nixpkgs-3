From: "sheganinans" <sheganinans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ATS-extsolve
Date: Sun, 03 May 2015 08:59:09 +0000
Message-ID: <7667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7667
X-GitHub-Login: sheganinans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy any ideas?

> cd ~/Projects/github/ATS-Postiats-contrib/contrib/libats-/wdblair/prelude/
> patsopt --constraint-export -tc -d TEST/quicksort.dats | patsolve
> exit(ATS): unmatched value at run-time:
> /tmp/nix-build-ats-extsolve-0pre6a9b752.drv-0/ATS-Postiats-contrib-6a9b752efb8af1e4f77213f9e81fc2b7fa050877/projects/MEDIUM/ATS-extsolve/parsing/parsing_c3nstr.dats: 479(line=37, offs=5) -- 536(line=38, offs=41)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7667
