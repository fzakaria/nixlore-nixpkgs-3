From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] metasploit: 3.3.1 -> 4.14.17
Date: Mon, 29 May 2017 16:27:38 +0000
Message-ID: <25788.c304696726@nixpkgs.nixlore.dev>
In-Reply-To: <25788@nixpkgs.nixlore.dev>
References: <25788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25788#issuecomment-304696726
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 it would probably better to pin the git ref to the latest hash in the `Gemfile` and default.nix, right? That way we can stay on upstream but still have stable source inputs.
