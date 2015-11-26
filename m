From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: reenable tests, allow override of configureFlags
Date: Thu, 26 Nov 2015 09:35:14 +0000
Message-ID: <11155.c159858310@nixpkgs.nixlore.dev>
In-Reply-To: <11155@nixpkgs.nixlore.dev>
References: <11155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11155#issuecomment-159858310
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pathsToLink missing is already fixed by #11271

If you install multiple packages with the same zsh site-function you would as far as I can tell get a file collision error? (Correct me if I'm wrong)

Could you update this PR to just include the test fixes as the rest should be working correctly now as far as I can see?
