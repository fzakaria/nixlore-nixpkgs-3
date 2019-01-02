From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile go project with cgo
Date: Wed, 02 Jan 2019 09:38:18 +0000
Message-ID: <52706.c450819939@nixpkgs.nixlore.dev>
In-Reply-To: <52706@nixpkgs.nixlore.dev>
References: <52706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52706#issuecomment-450819939
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ go list -f '{{.Stale}}' runtime/cgo
true
$ go list -f '{{.StaleReason}}' runtime/cgo
not installed but available in build cache
```
