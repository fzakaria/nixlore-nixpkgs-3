From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.3.18 -> 10.3.20
Date: Wed, 13 Nov 2019 02:20:41 +0000
Message-ID: <73267.c553207513@nixpkgs.nixlore.dev>
In-Reply-To: <73267@nixpkgs.nixlore.dev>
References: <73267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73267#issuecomment-553207513
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin I'm not sure what the state of your other PR is, but it has been sitting for a while. Since this is a security update I think it makes sense to have a very simple PR which can be merged quickly and have a backport in good time.

If your other PR is merged before this one that is fine too. Whatever gets security release faster is what we can go with.

@lilyball so this PR should be good to go on `darwin` now that I have updated... maybe? :smile: 

@filalex77 @jonringer @lilyball @Izorkin thanks for feedback so far. I had a busy day and didn't get a chance to respond so I appreciate the work you put in on this :tada:
