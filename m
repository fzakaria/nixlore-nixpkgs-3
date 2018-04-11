From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to install
Date: Wed, 11 Apr 2018 13:34:17 +0000
Message-ID: <34508.c380453490@nixpkgs.nixlore.dev>
In-Reply-To: <34508@nixpkgs.nixlore.dev>
References: <34508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34508#issuecomment-380453490
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wow - how would that result in an out-of-space error? 🤔

On Wed, Apr 11, 2018 at 1:00 PM Sondre Nilsen <notifications@github.com>
wrote:

> Just a follow up, setting boot.loader.efi.canTouchEfiVariables to false
> (I had mine as true) fixed the installation issue and then once NixOS has
> been installed you can set it back to true.
>
> —
> You are receiving this because you commented.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/34508#issuecomment-380412239>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlkXH0WtXQTfNfLJuT9sk79BnK5wOks5tneIzgaJpZM4R2bq3>
> .
>
