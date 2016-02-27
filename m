From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Sat, 27 Feb 2016 01:38:31 +0000
Message-ID: <12895.c189549037@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-189549037
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a failure to evaluate still:

```
18:46:15.370 error: attribute ‘kernelHeaders’ missing, at /var/lib/gocd-agent/pipelines/nixpkgs-prs/pkgs/os-specific/linux/dietlibc/default.nix:14:19
18:46:15.371 (use ‘--show-trace’ to show detailed location information)
18:46:15.415 /nix/store/5awhg8rsrpc18gw6v333zx2724wxibyx-nixpkgs-lint-1/bin/.nixpkgs-lint-wrapped: evaluation of ‘.’ failed
```
