From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Init at 0.97
Date: Thu, 09 Jun 2016 10:58:50 +0000
Message-ID: <16059.c224862956@nixpkgs.nixlore.dev>
In-Reply-To: <16059@nixpkgs.nixlore.dev>
References: <16059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16059#issuecomment-224862956
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rushmorem this seems to have failed the nightly build with

```
fatal_error: Bad image: version number check failed: 0
105/...-stdenv/setup: line 915:  2153 Aborted                 ./factor -script -e='"unix-x86.64" USING: system bootstrap.image memory ; make-image save 0 exit'
```

Any idea what I should do now?
