From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.17.0 -> 6.18.0
Date: Tue, 01 Oct 2019 00:36:46 +0000
Message-ID: <69747.r295319659@nixpkgs.nixlore.dev>
In-Reply-To: <69747@nixpkgs.nixlore.dev>
References: <69747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69747#pullrequestreview-295319659
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs some love

```
[nix-shell:~/.cache/nix-review/pr-69747]$ ./results/pmd/bin/run.sh --help
--help is NOT a valid application name, valid options are:pmd, cpd, cpdgui, designer, bgastviewer, designerold
./results/pmd/bin/run.sh: line 218: java: command not found

[nix-shell:~/.cache/nix-review/pr-69747]$ ./results/pmd/bin/run.sh designer
./results/pmd/bin/run.sh: line 110: [: : integer expression expected
./results/pmd/bin/run.sh: line 114: [: : integer expression expected
./results/pmd/bin/run.sh: line 218: java: command not found
```
