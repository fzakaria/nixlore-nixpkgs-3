From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 1.0.22 -> 1.0.27
Date: Tue, 15 Aug 2017 13:19:14 +0000
Message-ID: <28290.c322463544@nixpkgs.nixlore.dev>
In-Reply-To: <28290@nixpkgs.nixlore.dev>
References: <28290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28290#issuecomment-322463544
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of keybase fails on 17.03. Does it need a newer version of go?

```
# github.com/keybase/client/go/protocol/keybase1
go/src/github.com/keybase/client/go/protocol/keybase1/extras.go:1403: undefined: sort.Slice
go/src/github.com/keybase/client/go/protocol/keybase1/extras.go:1404: undefined: sort.Slice
go/src/github.com/keybase/client/go/protocol/keybase1/extras.go:1413: undefined: sort.Slice
go/src/github.com/keybase/client/go/protocol/keybase1/extras.go:1420: undefined: sort.Slice
builder for ‘/nix/store/k1avallx2xkh1db67bbajxanrvz23ijz-keybase-1.0.27.drv’ failed with exit code 1
```
