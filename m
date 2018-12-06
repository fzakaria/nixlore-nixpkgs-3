From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: Use alternative interpreters in multilib envs
Date: Thu, 06 Dec 2018 20:56:12 +0000
Message-ID: <51588.c445026574@nixpkgs.nixlore.dev>
In-Reply-To: <51588@nixpkgs.nixlore.dev>
References: <51588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51588#issuecomment-445026574
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig This has been redone with your suggestions in mind; namely, searching through interpreters in `$NIX_CC/nix-support` to find one with a matching architecture.

Thank you for the help!
