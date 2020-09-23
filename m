From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Wed, 23 Sep 2020 16:40:22 +0000
Message-ID: <79877.c697665571@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-697665571
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have started implementing a Nix builtin that would allow this. Work is in this branch: https://github.com/Infinisil/nix/tree/callFunctionDefaultArgs

Did you get it to a point where it’s mergable? I say we should still go ahead with this patch and then do it like with other lib functions when a builtin is introduced, conditionally use the builtin if it exists.
