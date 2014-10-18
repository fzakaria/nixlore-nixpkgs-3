From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: removed useless terminfo wrapping
Date: Sat, 18 Oct 2014 14:36:22 +0000
Message-ID: <4581.c59616181@nixpkgs.nixlore.dev>
In-Reply-To: <4581@nixpkgs.nixlore.dev>
References: <4581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4581#issuecomment-59616181
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's ok then, since tmux as no share/terminfo this commit seems safe. Your $user_environment should be ~/.nix-profile/, but that's not something to go in the wrapper, rather in nix.sh.
