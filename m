From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: varnishlog does not work
Date: Sat, 23 Jul 2016 15:14:32 +0000
Message-ID: <7495.c234723394@nixpkgs.nixlore.dev>
In-Reply-To: <7495@nixpkgs.nixlore.dev>
References: <7495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7495#issuecomment-234723394
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still a problem:

```
[nix-shell:~/projects/nixpkgs]$ varnishlog 
Can't open VSM file (Cannot open /nix/store/rkgz2xwlvnb7xvz1shczjff29fyinwb4-varnish-4.0.3/var/varnish/NdNdNx/_.vsm: No such file or directory
)
```
