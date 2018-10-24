From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Wed, 24 Oct 2018 20:33:02 +0000
Message-ID: <46534.c432817590@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-432817590
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW after I removed the conditionals this broke stdenv bootstrap by
causing the final stdenv to reference bootstrap tools.

More investigation needed, but please be sure to check this isn't broken
whenever the conditionals are dropped.

On Wed, 24 Oct 2018 07:37:04 -0700, John Ericson <notifications@github.com> wrote:
> Merged #46534 into master.
>
> --
> You are receiving this because your review was requested.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/46534#event-1923607572Non-text part: text/html
