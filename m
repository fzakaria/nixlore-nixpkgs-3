From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.42.1 -> 0.46
Date: Thu, 02 Aug 2018 18:32:53 +0000
Message-ID: <44363.c410025219@nixpkgs.nixlore.dev>
In-Reply-To: <44363@nixpkgs.nixlore.dev>
References: <44363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44363#issuecomment-410025219
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 error seems to be due to process limits on the builder:

```
runtime: failed to create new OS thread (have 12 already; errno=11)
runtime: may need to increase max user processes (ulimit -u)
```
