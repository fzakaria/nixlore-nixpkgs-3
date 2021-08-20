From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-analyzer is stuck at 3.4
Date: Fri, 20 Aug 2021 04:19:42 +0000
Message-ID: <15898.c902418846@nixpkgs.nixlore.dev>
In-Reply-To: <15898@nixpkgs.nixlore.dev>
References: <15898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15898#issuecomment-902418846
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be an issue anymore:

```
$ nix search -u  \.clang-analyzer
* nixpkgs.clang-analyzer (clang-analyzer-11.1.0)
  Clang Static Analyzer

* unstable.clang-analyzer (clang-analyzer-12.0.1)
  Clang Static Analyzer
```
