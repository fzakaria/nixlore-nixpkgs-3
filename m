From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox no WebGL on Intel hardware: FEATURE_FAILURE_GLXTEST_FAILED
Date: Thu, 30 Sep 2021 11:46:38 +0000
Message-ID: <81514.c931247730@nixpkgs.nixlore.dev>
In-Reply-To: <81514@nixpkgs.nixlore.dev>
References: <81514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81514#issuecomment-931247730
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think anything openGL  works if you don't install packages through
nixos environment.systemPackages due to OpenGL libs being global state.

On Thu, 30 Sept 2021, 12:08 David, ***@***.***> wrote:

> I still have the problem, using home-manager and tracking 21.05.
> Is there a ticket for this? How do we debug the situation we're in?
>
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/81514#issuecomment-931182203>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNIYOA67OC2TURTKCPOLUEQZIXANCNFSM4K7TC33Q>
> .
>
