From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transient test failures
Date: Fri, 15 Apr 2016 17:34:08 +0000
Message-ID: <14733.c210557885@nixpkgs.nixlore.dev>
In-Reply-To: <14733@nixpkgs.nixlore.dev>
References: <14733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14733#issuecomment-210557885
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks to me that the problem occurs on or around: http://hydra.nixos.org/build/34566924/log#line-1155

```
error: unit ‘network.target’ is inactive and there are no pending jobs
unit ‘network.target’ is inactive and there are no pending jobs
```
