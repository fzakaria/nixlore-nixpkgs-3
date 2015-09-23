From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Wed, 23 Sep 2015 20:53:31 +0000
Message-ID: <10026.c142725097@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-142725097
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built `dblatex` on 0d0be1387869f8ddc84a9548fc327015b7745ec4, and it downloaded and compiled everything just fine:

```
$ nix-build --no-out-link -A dblatex
/nix/store/wxmw9fmg8sxq3wvph3bmbyrik396hwzm-dblatex-0.3.7
```
