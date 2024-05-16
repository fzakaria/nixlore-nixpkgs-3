From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Thu, 16 May 2024 23:58:59 +0000
Message-ID: <57477.c2116396745@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-2116396745
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I created a very minimal module list (way smaller than @danbst one) and it evals in 3.2 seconds.

So seems we had a regression in nixos module eval performance recently :(  Eval times doubled whilst the module list is smaller

https://github.com/arianvp/lolmin/actions/runs/9120699581/job/25078546117
