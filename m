From: "tizoc" <tizoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] shen-sbcl: init at 3.0.3
Date: Fri, 29 May 2020 12:24:30 +0000
Message-ID: <88915.c635943902@nixpkgs.nixlore.dev>
In-Reply-To: <88915@nixpkgs.nixlore.dev>
References: <88915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88915#issuecomment-635943902
X-GitHub-Login: tizoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I was able to successfully build the shen-sbcl package under OSX

```
bash-3.2$ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
bash-3.2$ nix-build -A shen-sbcl
# ...... snip ......
patching script interpreter paths in /nix/store/cqb82sl7yfr0yag7a73j9c5rmxcd34i6-shen-sbcl-3.0.3
/nix/store/cqb82sl7yfr0yag7a73j9c5rmxcd34i6-shen-sbcl-3.0.3
bash-3.2$ result/bin/shen-sbcl 

Shen, copyright (C) 2010-2015 Mark Tarver
www.shenlanguage.org, Shen 22.2
running under Common Lisp, implementation: SBCL
port 3.0.3 ported by Mark Tarver, Robert Koeninger and Bruno Deferrari
exit REPL with (cl.exit)

(0-) 
```
