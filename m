From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update terragrunt to latest release 0.12.5
Date: Sun, 07 May 2017 09:28:56 +0000
Message-ID: <25472.c299693023@nixpkgs.nixlore.dev>
In-Reply-To: <25472@nixpkgs.nixlore.dev>
References: <25472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25472#issuecomment-299693023
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream test seems to be not working on x686 anymore: https://hydra.nixos.org/build/52549746

```
....
go/src/github.com/hashicorp/terraform/builtin/providers/circonus/metric_test.go:16: constant 4250221491 overflows int
FAIL	github.com/hashicorp/terraform/builtin/providers/circonus [build failed]
....
```
