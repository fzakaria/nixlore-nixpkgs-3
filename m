From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python37Packages.zeep: 3.2.0 -> 3.3.0
Date: Sat, 23 Mar 2019 00:17:12 +0000
Message-ID: <57469.c475821762@nixpkgs.nixlore.dev>
In-Reply-To: <57469@nixpkgs.nixlore.dev>
References: <57469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57469#issuecomment-475821762
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Oh thanks, I read `doCheck = !isPy3k` the wrong way.

Happy to find out that pytest finally works on Python 3. The PR to enable that is #58154.

Python 2 is not going to work because the new dependencies don't support it.
