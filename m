From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Riemann-tools service could use more options
Date: Fri, 30 Dec 2016 18:21:41 +0000
Message-ID: <21506.c269804638@nixpkgs.nixlore.dev>
In-Reply-To: <21506@nixpkgs.nixlore.dev>
References: <21506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21506#issuecomment-269804638
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair, I see the maintenance hassle.

Regarding the "annoying" point: As a NixOS user, don't I *want* my build to
fail if a Nix upgrade introduces a new version of some software that
doesn't work with my previous options? Isn't failure at runtime more
annoying?

On Fri, Dec 30, 2016, 5:24 AM Bjørn Forsman <notifications@github.com>
wrote:

> Personally I feel having an "extraOptions" option, of (type listOf str) is
> fine. (Although a dedicated "port" option seems OK.)
>
> My reasoning:
>
>    1. Programs change. Keeping NixOS options up-to-date is more work.
>    (And annoying if you're testing out some new/old version with incompatible
>    interface and the NixOS module insists on passing options that the program
>    doesn't accept.
>    2. "man configuration.nix" is crowded enough as is. I think each
>    "service.*" should have its own manpage, but until that happens, no need to
>    bloat it more.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/21506#issuecomment-269755440>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAYZZlyVeMpLfAIh6raa2GzN7HT5ER39ks5rNNvIgaJpZM4LX2AZ>
> .
>
