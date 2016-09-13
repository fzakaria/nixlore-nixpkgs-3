From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Add arguments for run- and test-time dependencies.
Date: Tue, 13 Sep 2016 11:46:32 +0000
Message-ID: <18520.c246655945@nixpkgs.nixlore.dev>
In-Reply-To: <18520@nixpkgs.nixlore.dev>
References: <18520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18520#issuecomment-246655945
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `makeWrappers` to `executableToolDepends` should do the trick, but I haven't tested it.
