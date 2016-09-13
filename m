From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Add arguments for run- and test-time dependencies.
Date: Tue, 13 Sep 2016 10:33:20 +0000
Message-ID: <18520.c246641410@nixpkgs.nixlore.dev>
In-Reply-To: <18520@nixpkgs.nixlore.dev>
References: <18520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18520#issuecomment-246641410
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm OK - I tried the combinators first but had some trouble making them pick up wrapProgram because that seems to be a setup hook. I'll close and try to find a different approach.
