From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim and plugin managing
Date: Tue, 21 Oct 2014 14:31:15 +0000
Message-ID: <4569.c59936452@nixpkgs.nixlore.dev>
In-Reply-To: <4569@nixpkgs.nixlore.dev>
References: <4569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4569#issuecomment-59936452
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga: I didn't know our vim-plugins aren't fully loading. (I'm still using VAM, although I'm thinking of switching to vim-plugins from nixpkgs.)

Is it just stuff in "after/" that's not loading? What does pathogen do to load plugins? I'm sure pathogen has more features than just loading plugins (I mean, it fetches and "builds" plugins too, right?). Maybe we could just take a look at its "loading code" and copy (parts of) it?
