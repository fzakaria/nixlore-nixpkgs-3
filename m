From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `beforePlugins` removed from vim-utils causes issues for some vim plugins
Date: Thu, 07 May 2020 21:22:39 +0000
Message-ID: <86849.c625504647@nixpkgs.nixlore.dev>
In-Reply-To: <86849@nixpkgs.nixlore.dev>
References: <86849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86849#issuecomment-625504647
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on how involved you want to get, you could fix `julia` too. Nothing is off-limits for anybody :)

You shouldn't have to rebuild llvm, that's not broken and in the channels. Lets keep the discussion on `beforePlugins` here though, feel free to open another issue/PR if you want to discuss julia/virtualbox.
