From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Init various coc extension plugins
Date: Tue, 29 Oct 2019 17:31:21 +0000
Message-ID: <64426.c547540789@nixpkgs.nixlore.dev>
In-Reply-To: <64426@nixpkgs.nixlore.dev>
References: <64426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64426#issuecomment-547540789
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvolosatovs, I've also stopped going to the docs, in part due to my struggles with coc extensions. I'm currently writing a deep dive about what exactly happens when one installs a Nix package. It has been highly informative. I follow a workflow similar to yours. (Didn't know that `configuration.nix` had a man page, though, thanks for the tip!)

However, I don't think that "the documentation is bad, so check the source code" is a good state of affairs for the community. Merging broken code merely compounds the problem.

I'd like to take a crack at fixing the broken extensions this week.
