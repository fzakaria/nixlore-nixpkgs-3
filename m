From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSSL closure size increase
Date: Wed, 05 Sep 2018 10:20:21 +0000
Message-ID: <45460.c418679086@nixpkgs.nixlore.dev>
In-Reply-To: <45460@nixpkgs.nixlore.dev>
References: <45460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45460#issuecomment-418679086
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds fairly good now.
```
$ nix path-info -f . openssl.out -r | xargs du -sc | sort -n
3616    /nix/store/9kr8r78bwk12050ppywfbhg1vrsd6dp8-openssl-1.0.2p
26428   /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27
30044   total
```
