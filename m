From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add services.jenkins.jobBuilder option
Date: Thu, 22 Oct 2015 20:44:31 +0000
Message-ID: <10551.c150350962@nixpkgs.nixlore.dev>
In-Reply-To: <10551@nixpkgs.nixlore.dev>
References: <10551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10551#issuecomment-150350962
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I don't have a strong opinion about any of your questions, I'll just prefer using nix instead of string concatenation when generating jenkins jobs (for example, for using real functions instead of weird yaml macros).

But if your "builtins.toJSON" example works, it'll also suit my needs :).

Either way, it'll be very useful to me, thanks!
