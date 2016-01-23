From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundlerEnv: add wrapper
Date: Sat, 23 Jan 2016 22:39:31 +0000
Message-ID: <12284.c174227805@nixpkgs.nixlore.dev>
In-Reply-To: <12284@nixpkgs.nixlore.dev>
References: <12284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12284#issuecomment-174227805
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arg... I attempted to follow up on this the other day via email, but GitHub apparently didn't append my comment to this PR...

Anyway, I wanted to point out that I think the bin stubs already cover this - do they not? They set the `BUNDLE_GEMFILE`, `BUNDLE_PATH` and `GEM_PATH` variables here:

https://github.com/NixOS/nixpkgs/blob/b6c06e216bb3bface40eb8ea6576b25f9b2971dd/pkgs/development/interpreters/ruby/bundler-env/gen-bin-stubs.rb#L32-L36

Or am I missing what this PR is intend for?
