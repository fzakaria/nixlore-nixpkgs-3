From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Pleasant ruby
Date: Mon, 26 Jan 2015 21:42:31 +0000
Message-ID: <4677.c71544294@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677#issuecomment-71544294
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cstrahan, it's kind-of customary that people who commit a change that breaks other packages make an effort to fix the breakage. I believe that your commit broke gitlab and several other packages (see my previous comment). Do you intend to do anything about that?

I'm sorry - I didn't see a GitHub notification for the comments on this thread.

> It appears that this change broke evaluation of
> - gist,
> - gitlab,
> - gitlab-shell,
> - gem-nix, and
> - loadRubyEnv.

I resolved those a couple days ago after @iElectric pointed them out to me on IRC. GitLab currently builds, but I still need to test running the service.

> @cstrahan Are you working on this? (terminal_notifier)

Yes, I'll have that fixed shortly.
