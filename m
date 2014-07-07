From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Improvements to handing vim and vim plugins
Date: Mon, 07 Jul 2014 23:02:09 +0000
Message-ID: <3122.c48252537@nixpkgs.nixlore.dev>
In-Reply-To: <3122@nixpkgs.nixlore.dev>
References: <3122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3122#issuecomment-48252537
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to merge this, except for the "Remove wrapVim" commit. I don't use the wrapper, and I agree that wrappers in general can be confusing to users (includes me). But I'd like @wizeman to get a say in this, as he wrote the wrapper. Also worth mentioning, the discussion of the wrapper and some alternatives to it, in issue https://github.com/NixOS/nixpkgs/pull/959.
