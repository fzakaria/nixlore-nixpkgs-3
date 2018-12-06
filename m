From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.3.8 -> 1.3.9
Date: Thu, 06 Dec 2018 12:09:22 +0000
Message-ID: <51610.c444850587@nixpkgs.nixlore.dev>
In-Reply-To: <51610@nixpkgs.nixlore.dev>
References: <51610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51610#issuecomment-444850587
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ```mkOverride``` trick from HA @dotlambda - it's really nice pattern to follow for python applications

> However, you could alternatively override src by providing a complete src = fetchFromGitHub 

I'm very much in favour of simply ignoring the tests for one cycle as it will "fix itself" as you say.
