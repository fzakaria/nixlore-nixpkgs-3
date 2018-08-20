From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undervolt: init at 0.2.8
Date: Mon, 20 Aug 2018 10:36:02 +0000
Message-ID: <44919.c414272360@nixpkgs.nixlore.dev>
In-Reply-To: <44919@nixpkgs.nixlore.dev>
References: <44919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44919#issuecomment-414272360
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr: Thanks for the review! I've implemented your recommendations.

I also noticed that the logging in `journalctl -u undervolt` was _very_ verbose as I was always setting the `-v` flag so I've moved that behind an option. I've tested this new setting and everything seems fine.

Finally I've rebased this against master so hopefully there shouldn't be any conflicts if we feel it's ready to merge.

Thanks again and please let me know if there's anything else preventing this from being merged \:)
