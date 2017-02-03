From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catch: 1.5.0 -> 1.7.0
Date: Fri, 03 Feb 2017 12:06:34 +0000
Message-ID: <22385.c277232238@nixpkgs.nixlore.dev>
In-Reply-To: <22385@nixpkgs.nixlore.dev>
References: <22385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22385#issuecomment-277232238
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, these things happen and it wasn't intentional. I've cherry-picked the cleanup to use upstream's install target for you since I find that change reasonable and still relevant. If you do not approve please make a PR to revert fd005d0d7283dd62c69598c6bb7969b69ac9ebb8, and thanks!
