From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools: bump to latest commit
Date: Sun, 28 Oct 2018 22:46:48 +0000
Message-ID: <49371.c433749527@nixpkgs.nixlore.dev>
In-Reply-To: <49371@nixpkgs.nixlore.dev>
References: <49371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49371#issuecomment-433749527
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, I was also thinking about doing this. Do you know if this fixes nm on 10.14?

```
$ nm /usr/lib/libSystem.B.dylib
nm: for architecture x86_64 object: /usr/lib/libSystem.B.dylib malformed object (unknown load command 8)
```
