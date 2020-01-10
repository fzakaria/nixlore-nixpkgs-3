From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] Mark various versions of firefox and derivatives as vulnerable
Date: Fri, 10 Jan 2020 09:35:20 +0000
Message-ID: <77398.c572950754@nixpkgs.nixlore.dev>
In-Reply-To: <77398@nixpkgs.nixlore.dev>
References: <77398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77398#issuecomment-572950754
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/77361#issuecomment-572712011 for why I created this. I understand 19.03 is EOL (although to be honest the information seems to be somewhat hidden in the release notes - also discussed in #77361).

I was in two minds about creating the PR, but I noticed that release-19.03 is still getting new commits, so I thought it might be worth marking the browsers as insecure because I believe they have a large impact on many users (sorry, I have no numbers to substantiate this claim, so take it as a personal opinion).

If you think it's not worth proceeding, I am OK with closing the PR and so be it. I can submit a new PR for master and 19.09 though.

Thank you very much.
