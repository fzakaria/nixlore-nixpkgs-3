From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: link to libclang.dylib at absolute path on darwin
Date: Sun, 30 Apr 2017 22:22:47 +0000
Message-ID: <25309.c298261287@nixpkgs.nixlore.dev>
In-Reply-To: <25309@nixpkgs.nixlore.dev>
References: <25309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25309#issuecomment-298261287
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed similar behaviour with https://github.com/NixOS/nixpkgs/pull/25352, not sure if there's a reason for it but that's set in the library id of libclang.

```
$ otool -D result/lib/libclang.dylib
result/lib/libclang.dylib:
@rpath/libclang.dylib
```
