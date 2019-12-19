From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glirc: init at 2.33.1
Date: Thu, 19 Dec 2019 15:15:34 +0000
Message-ID: <75945.c567531006@nixpkgs.nixlore.dev>
In-Reply-To: <75945@nixpkgs.nixlore.dev>
References: <75945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75945#issuecomment-567531006
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kiwi Thanks for this PR.
>
> Could you rebase this on top of the `haskell-updates` branch?
>
> Also, if you'd like this to never be marked broken, you can add yourself as a maintainer for this package:
>
> https://github.com/NixOS/nixpkgs/blob/bf29ba5a7fc1f08c109d94dc9d083927c0aa50cc/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2538
>
> We would expect you to fix up `glirc` if it ever breaks in the future.

<del>I am trying to rebase but it seems to not be going well...</del>

I believe to have done this properly now.

Though the tests are failing so I'm not sure what's going on.
