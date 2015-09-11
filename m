From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: 1.5 darwin
Date: Fri, 11 Sep 2015 10:32:05 +0000
Message-ID: <9558.c139512203@nixpkgs.nixlore.dev>
In-Reply-To: <9558@nixpkgs.nixlore.dev>
References: <9558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9558#issuecomment-139512203
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR allows you to build `go15Packages.go` on Darwin, but `go15Packages.crypto` fails:

```
runtime/cgo
go install runtime/cgo: open /nix/store/awx3r2ha5aksx87wy64cz0wgfv7dcziy-go-1.5/share/go/pkg/darwin_amd64/runtime/cgo.a: permission denied
```
