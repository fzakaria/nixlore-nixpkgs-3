From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Init various coc extension plugins
Date: Tue, 29 Oct 2019 16:05:12 +0000
Message-ID: <64426.c547499129@nixpkgs.nixlore.dev>
In-Reply-To: <64426@nixpkgs.nixlore.dev>
References: <64426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64426#issuecomment-547499129
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just mark the broken coc plugins as such to avoid confusion for now.
After switching to coc and opening this PR I found myself not using any plugins besides vanilla coc, so adding necessary overrides fell down on my priority list.
@malob did you make any progress on this by any chance?

@earksiinni I actually stopped searching for answers in the docs and most of the time just read the source. For NixOS option I `man configuration.nix` first, search for the option I'm interested in(or find such) and then use the filepaths specified to read the source. For packages I just `grep`/(or `rg` in my case) the codebase. That way I can also use `git blame` to find relevant commits/PRs, which may have additional context.
