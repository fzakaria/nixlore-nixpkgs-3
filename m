From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv: Create a setuid wrapper
Date: Sun, 01 Jan 2017 11:58:30 +0000
Message-ID: <21387.c269900353@nixpkgs.nixlore.dev>
In-Reply-To: <21387@nixpkgs.nixlore.dev>
References: <21387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21387#issuecomment-269900353
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But surely, since it would only be a stub program which sets up the
namespace and exits, AND we control the executable, the risk is gone...?

On Sun, 1 Jan 2017 at 21:10 Nikolay Amiantov <notifications@github.com>
wrote:

> It's not much difference in terms of attack surface (again, in my opinion
> -- that is, if I rightly understand where the most security risk comes from
> with userns) -- one only needs now to perform the attack via blessed
> executable instead of their own.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/21387#issuecomment-269899100>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AB2crAoWUVcW7K217z3KNxhGPlvxZ27Nks5rN4mTgaJpZM4LVKXx>
> .
>
