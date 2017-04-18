From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor command-not-found
Date: Tue, 18 Apr 2017 09:20:45 +0000
Message-ID: <24962.c294742385@nixpkgs.nixlore.dev>
In-Reply-To: <24962@nixpkgs.nixlore.dev>
References: <24962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24962#issuecomment-294742385
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin This PR only provides a way to enable and disable `command-not-found` hooks for both bash and zsh. Replacing the tool which does the lookup itself is trivial in the future. Also dbPath can be reused i guess because somehow the information about available programs will be cached in some kind of artifact.

I'd really like to see my PR being merged to avoid having to maintain a fork of nixpkgs with this commit cherry-picked on top for the rest of eternity ;)
