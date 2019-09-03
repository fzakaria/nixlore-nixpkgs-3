From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitlab results in 404 for at least shrinkpath.el when trying to build doom-modeline
Date: Tue, 03 Sep 2019 14:17:03 +0000
Message-ID: <67434.c527478635@nixpkgs.nixlore.dev>
In-Reply-To: <67434@nixpkgs.nixlore.dev>
References: <67434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67434#issuecomment-527478635
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, appearanlty I was using a different version of nix packages in the module, fixed here:

https://github.com/jappeace/linux-config/commit/ac977d86f5627315349e69be07f627b90e2e575d

It's strange because I would've expected to use the same nixpkgs as the parent project:
here:https://github.com/jappeace/linux-config/blob/bto/configuration.nix#L23

Doesn't modules autoamtically fill in that argument?

Anyway fixed for me now.
