From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor ~200 package from python-packages.nix -> python-modules
Date: Tue, 16 Oct 2018 00:44:08 +0000
Message-ID: <48471.c430061934@nixpkgs.nixlore.dev>
In-Reply-To: <48471@nixpkgs.nixlore.dev>
References: <48471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48471#issuecomment-430061934
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Mic92 you were extremely helpful. I am planning to continue moving python packages to `python-modules`. Is this commit too large or can I continue and just merge later? I have worked very hard to not update any packages where possible. Also have fixed a few broken packages as well. The only major change is that I would change `fetch...` -> `fetchPypi` so that it is easier to update in the future. There are 550 more.
