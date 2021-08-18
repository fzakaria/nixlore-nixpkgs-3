From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] rstudio is broken
Date: Wed, 18 Aug 2021 13:07:03 +0000
Message-ID: <85921.c901099981@nixpkgs.nixlore.dev>
In-Reply-To: <85921@nixpkgs.nixlore.dev>
References: <85921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85921#issuecomment-901099981
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, yet another failure:

```
$ nix-shell -p rstudio --run "rstudio"
/nix/store/p0ngr8w2g7s4nfja1rw2hrbwwj0fqhax-qtwebengine-5.14.2/libexec/QtWebEngineProcess: /nix/store/ikl21vjfq900ccbqg1xasp83kadw6q8y-glibc-2.32-46/lib/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/bp3wngs9xnrh4il4n86wc8xvhsi8la00-gfortran-9.3.0-lib/lib/libstdc++.so.6)
/tmp/nix-shell-31748-0/rc: Zeile 1: 31774 Trace/breakpoint trap   (Speicherabzug geschrieben) rstudio
```
