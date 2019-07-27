From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-chromecast: init at 0.0.11
Date: Sat, 27 Jul 2019 16:53:44 +0000
Message-ID: <65447.c515698361@nixpkgs.nixlore.dev>
In-Reply-To: <65447@nixpkgs.nixlore.dev>
References: <65447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65447#issuecomment-515698361
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it does not seem to be supported on aarch64

```
# github.com/hashicorp/go.net/ipv4
../go/pkg/mod/github.com/hashicorp/go.net@v0.0.1/ipv4/sockopt_asmreqn_unix.go:20:12: undefined: getsockopt
../go/pkg/mod/github.com/hashicorp/go.net@v0.0.1/ipv4/sockopt_asmreqn_unix.go:41:42: undefined: setsockopt
../go/pkg/mod/github.com/hashicorp/go.net@v0.0.1/ipv4/sockopt_unix.go:29:12: undefined: getsockopt
../go/pkg/mod/github.com/hashicorp/go.net@v0.0.1/ipv4/sockopt_unix.go:51:42: undefined: setsockopt
github.com/hashicorp/go.net/ipv6
# github.com/hashicorp/go.net/ipv6
../go/pkg/mod/github.com/hashicorp/go.net@v0.0.1/ipv6/sockopt_rfc3493_unix.go:105:42: undefined: setsockopt
../go/pkg/mod/github.com/hashicorp/go.net@v0.0.1/ipv6/sockopt_rfc3493_unix.go:114:42: undefined: setsockopt
../go/pkg/mod/github.com/hashicorp/go.net@v0.0.1/ipv6/sockopt_rfc3542_unix.go:54:12: undefined: getsockopt
../go/pkg/mod/github.com/hashicorp/go.net@v0.0.1/ipv6/sockopt_rfc3542_unix.go:75:12: undefined: getsockopt
../go/pkg/mod/github.com/hashicorp/go.net@v0.0.1/ipv6/sockopt_rfc3542_unix.go:82:42: undefined: setsockopt
```
