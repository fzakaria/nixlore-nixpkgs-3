From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: 1.14.0 -> 1.14.1
Date: Fri, 16 Nov 2018 09:13:53 +0000
Message-ID: <50437.c439329862@nixpkgs.nixlore.dev>
In-Reply-To: <50437@nixpkgs.nixlore.dev>
References: <50437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50437#issuecomment-439329862
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build makemkv

It seems old sources are moved to:
```shell
http://www.makemkv.com/download/old/makemkv-bin-${version}.tar.gz
http://www.makemkv.com/download/old/makemkv-oss-${version}.tar.gz
```
I wonder if we should set those as fallback URLs to avoid a failure at every upstream bump
