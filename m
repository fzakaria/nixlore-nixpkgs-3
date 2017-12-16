From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlistore: 0.9 -> perkeep 20170505
Date: Sat, 16 Dec 2017 12:34:43 +0000
Message-ID: <32697.c352180814@nixpkgs.nixlore.dev>
In-Reply-To: <32697@nixpkgs.nixlore.dev>
References: <32697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32697#issuecomment-352180814
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the machine was doing nothing but compiling Go at the time of this
fairly. Before and after the build it had a load of 0.
On Sat, Dec 16, 2017 at 7:24 AM Orivej Desh <notifications@github.com>
wrote:

> Go tests are fairly stable on non aarch64 (linux
> <https://hydra.nixos.org/job/nixpkgs/trunk/go_1_8.x86_64-linux/all>,
> darwin
> <https://hydra.nixos.org/job/nixpkgs/trunk/go_1_8.x86_64-darwin/all>),
> they fail either due to thread exhaustion (e.g.
> https://hydra.nixos.org/build/65201151) or due to being starved on CPU.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/32697#issuecomment-352180288>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAErrDu5dpM3R9jjIg_Fm4cCgM79uY5uks5tA7aDgaJpZM4RC_75>
> .
>
