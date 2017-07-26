From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Wed, 26 Jul 2017 19:07:42 +0000
Message-ID: <27426.c318152337@nixpkgs.nixlore.dev>
In-Reply-To: <27426@nixpkgs.nixlore.dev>
References: <27426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426#issuecomment-318152337
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you make it OR together with .sslOnly? That way there's no breakage in
17.09 and we can remove it in the release after that…

On Wed, Jul 26, 2017, 5:35 PM Michele Guerini Rocco <
notifications@github.com> wrote:

> Currently .enableSSL = true; doesn't do anything besides triggering the
> warning. Is it ok?
>
> —
> You are receiving this because you commented.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/27426#issuecomment-318091416>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AADWln2tajWZ-84Rhd39U9VbK8qAA3vGks5sR1y9gaJpZM4OZWMq>
> .
>
