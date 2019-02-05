From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undeclared identifier '__inline_isnanl' on Darwin
Date: Tue, 05 Feb 2019 22:17:08 +0000
Message-ID: <54586.c460825938@nixpkgs.nixlore.dev>
In-Reply-To: <54586@nixpkgs.nixlore.dev>
References: <54586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54586#issuecomment-460825938
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may be able to use freebsd's math.h as an alternative:

https://github.com/freebsd/freebsd/blob/1d6e4247415d264485ee94b59fdbc12e0c566fd0/lib/msun/src/math.h#L211
