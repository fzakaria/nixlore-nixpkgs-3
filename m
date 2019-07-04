From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispell: 3.3.02 -> 3.4.00
Date: Thu, 04 Jul 2019 13:42:54 +0000
Message-ID: <64285.r258051465@nixpkgs.nixlore.dev>
In-Reply-To: <64285@nixpkgs.nixlore.dev>
References: <64285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64285#pullrequestreview-258051465
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64285` passes on NixOS
diff LGTM (not sure about license, but it's not a standard bsd license)
binary works

```
[9 built, 109 copied (2416.5 MiB), 287.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64285
7 package were build:
hunspellDicts.de-at hunspellDicts.de-ch hunspellDicts.de-de ibus-engines.typing-booster ispell rstudio rstudioWrapper
```

```
 ./results/ispell/bin/ispell --help
Usage: ./results/ispell/bin/ispell [-dfile | -pfile | -wchars | -Wn | -t | -n | -H | -x | -b | -S | -B | -C | -P | -m | -Lcontext | -M | -N | -Ttype | -ktype kws | -Fpgm | -V] file .....
...
```
```
$ nix path-info -Sh ./results/ispell
/nix/store/2mcnwx69llq63g3y46q84zby9131wyfj-ispell-3.4.00         34.9M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
