From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No output defined for shell (bash/zsh/fish) completion files
Date: Sat, 10 Dec 2016 22:16:57 +0000
Message-ID: <21053.c266243847@nixpkgs.nixlore.dev>
In-Reply-To: <21053@nixpkgs.nixlore.dev>
References: <21053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21053#issuecomment-266243847
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would introduce `completions` output that would have autocompletions. We also have man output, so this does seem similar to the way how we currently do things.
