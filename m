From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: tasty-ant-xml is broken with ghc7103
Date: Tue, 31 Jan 2017 20:11:16 +0000
Message-ID: <22008.c276477784@nixpkgs.nixlore.dev>
In-Reply-To: <22008@nixpkgs.nixlore.dev>
References: <22008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22008#issuecomment-276477784
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally speaking, the `ghc7103` is not a supported package set, i.e. we don't necessarily make an effort to keep everything in there compiling. If someone were to provide a PR that remedies this particular issue, then we'd happily merge it, but keeping an open issue around on Github seems like overkill (since no Nixpkggs maintainer is going to care about it). Therefore, I'm closing this issue and encourage anyone who cares about this build to submit a PR that fixes it.
