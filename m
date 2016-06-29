From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vips: 8.2.2 -> 8.3.1 and dependency nip2: 8.0 -> 8.3.0
Date: Wed, 29 Jun 2016 09:55:55 +0000
Message-ID: <16574.c229311698@nixpkgs.nixlore.dev>
In-Reply-To: <16574@nixpkgs.nixlore.dev>
References: <16574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16574#issuecomment-229311698
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

travis is failing due to space issues

this builds locally on my machine

```
[nix-shell:~/git/github.com/womfoo/nixpkgs]$ nox-review wip
Building in /run/user/2000/nox-review-x34pll9h: vips nip2
/nix/store/zhbwij363a4j6j8cmg44m266pi30f617-vips-8.3.1
/nix/store/7v2v0k0aj5j6i655p2nyxhi55h4wi59m-nip2-8.3.0
Result in /run/user/2000/nox-review-x34pll9h
total 0
lrwxrwxrwx 1 kranium users 54 Jun 28 19:46 result -> /nix/store/zhbwij363a4j6j8cmg44m266pi30f617-vips-8.3.1
lrwxrwxrwx 1 kranium users 54 Jun 28 19:46 result-2 -> /nix/store/7v2v0k0aj5j6i655p2nyxhi55h4wi59m-nip2-8.3.0
```
