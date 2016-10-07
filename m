From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: deprecation, warnRenamed, release constants
Date: Fri, 07 Oct 2016 08:20:31 +0000
Message-ID: <19315.c252180786@nixpkgs.nixlore.dev>
In-Reply-To: <19315@nixpkgs.nixlore.dev>
References: <19315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19315#issuecomment-252180786
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure, I haven’t used `nix-env` for over a year I think. I hear it does … strange things. :)
Can we add some metadata it can use to find out about deprecations? I’d like to get rid of the special “skipping `abort` and `error` from `nix-env` sooner or later, it makes a lot of things very awkward.
