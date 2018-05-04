From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yowsup: 2.5.2 -> 2.5.7
Date: Fri, 04 May 2018 06:43:26 +0000
Message-ID: <39926.c386517379@nixpkgs.nixlore.dev>
In-Reply-To: <39926@nixpkgs.nixlore.dev>
References: <39926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39926#issuecomment-386517379
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the following comment contains several resources that explain the issue: https://github.com/tgalal/yowsup/issues/2416#issuecomment-365113486

Unfortunately the combination of `six==1.11` and Python 2.7 breaks the test suite and the binary.
Unless we use `six==1.10` for this package (which might require a certain amount of effort as explained in the commit message) I think that the easiest solution might be to keep Python 2.7 disabled for now.
