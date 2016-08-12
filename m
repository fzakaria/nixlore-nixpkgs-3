From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] caddy: 0.8.3 -> 0.9
Date: Fri, 12 Aug 2016 12:31:36 +0000
Message-ID: <17680.c239433809@nixpkgs.nixlore.dev>
In-Reply-To: <17680@nixpkgs.nixlore.dev>
References: <17680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17680#issuecomment-239433809
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had to update net to fix:

```
# github.com/lucas-clemente/quic-go/h2quic
go/src/github.com/lucas-clemente/quic-go/h2quic/request.go:24: h.IsPseudo undefined (type "golang.org/x/net/http2/hpack".HeaderField has no field or method IsPseudo)
```
