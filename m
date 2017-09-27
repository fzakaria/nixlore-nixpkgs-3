From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reinstate GHC v8.0.1
Date: Wed, 27 Sep 2017 13:39:54 +0000
Message-ID: <29791.c332523849@nixpkgs.nixlore.dev>
In-Reply-To: <29791@nixpkgs.nixlore.dev>
References: <29791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29791#issuecomment-332523849
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this commit breaks `stack build`:
```
[gebner:~/tip-tools] master ± stack build
Downloaded lts-7.7 build plan.
error: attribute ‘ghc801’ missing, at (string):1:60
(use ‘--show-trace’ to show detailed location information)
```
