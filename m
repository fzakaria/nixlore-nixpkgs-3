From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dfhack doesn't put its binaries on the `$PATH`
Date: Fri, 06 Apr 2018 14:31:55 +0000
Message-ID: <38307.c379271511@nixpkgs.nixlore.dev>
In-Reply-To: <38307@nixpkgs.nixlore.dev>
References: <38307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38307#issuecomment-379271511
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange, it works for me:
```
$ nix-build -E 'with import <nixpkgs> {}; dwarf-fortress.override { enableDFHack = true; }'
/nix/store/0jpx3lm2b3bnwi1qg1mfxkp5ncwscxqk-dwarf-fortress-0.44.05
```
