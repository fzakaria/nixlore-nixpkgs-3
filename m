From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Prometheus: upgrade configuration module to use the 2.x package
Date: Mon, 05 Nov 2018 18:39:55 +0000
Message-ID: <46069.c435986280@nixpkgs.nixlore.dev>
In-Reply-To: <46069@nixpkgs.nixlore.dev>
References: <46069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46069#issuecomment-435986280
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I partially agree. How long is the 1.x branch still receiving updates? If
not then I am for deprecating it with 19.03.

On Mon, 5 Nov 2018, 19:35 Robin Gloster, <notifications@github.com> wrote:

> Do we really need to create more users for prometheus2 etc.? This PR seems
> far to complicated, I'd personally just copy over the prometheus file, fix
> the options and paths for prometheus2 and deprecate the old module and
> remove that file after 19.03?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/46069#issuecomment-435984858>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAm_dDkMOYfa78JckLanI5zY89r7HOIdks5usIUNgaJpZM4WZ1fd>
> .
>
