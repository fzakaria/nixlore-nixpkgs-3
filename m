From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage rust nightly
Date: Fri, 30 Nov 2018 20:57:12 +0000
Message-ID: <51208.c443337106@nixpkgs.nixlore.dev>
In-Reply-To: <51208@nixpkgs.nixlore.dev>
References: <51208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51208#issuecomment-443337106
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about the nightly expression, but the stable expression should be enough: you just have to 
```
export RUSTC_BOOTSRAP=1
```
and a stable rust compiler will behave as a nightly one.
