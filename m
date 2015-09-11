From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: 1.5 darwin
Date: Fri, 11 Sep 2015 10:48:07 +0000
Message-ID: <9558.c139514340@nixpkgs.nixlore.dev>
In-Reply-To: <9558@nixpkgs.nixlore.dev>
References: <9558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9558#issuecomment-139514340
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the issue where the `go get` commands will try to fetch cgo.a and fail, but it would still be working afterwards.

Another solution might be to provide the dsymutil util instead of using a shim.
