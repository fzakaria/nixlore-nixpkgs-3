From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome fails to find libpangocairo
Date: Thu, 14 Apr 2016 16:40:50 +0000
Message-ID: <14695.c210041297@nixpkgs.nixlore.dev>
In-Reply-To: <14695@nixpkgs.nixlore.dev>
References: <14695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14695#issuecomment-210041297
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also have `makeBinPath` and `makeSearchPathOutputs "lib64" ["lib"]` (which I've added recently and want to replace with `makeSearchPathOutput "lib" "lib64"` in https://github.com/NixOS/nixpkgs/pull/14694 -- but feel free to use it, I'll update it in the PR).
