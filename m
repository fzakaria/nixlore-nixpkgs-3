From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow-haskell dependencies.
Date: Thu, 28 May 2020 12:03:50 +0000
Message-ID: <88604.c635296865@nixpkgs.nixlore.dev>
In-Reply-To: <88604@nixpkgs.nixlore.dev>
References: <88604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88604#issuecomment-635296865
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikesperber It would probably be easier just to take out the `tensorflow-mnist` package.  It sounds like the authors are saying it was an example package and never meant to be on Hackage.
