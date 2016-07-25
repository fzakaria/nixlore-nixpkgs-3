From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rename mutableUsers to onlyDeclarative
Date: Mon, 25 Jul 2016 09:41:17 +0000
Message-ID: <17210.c234907887@nixpkgs.nixlore.dev>
In-Reply-To: <17210@nixpkgs.nixlore.dev>
References: <17210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17210#issuecomment-234907887
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't just rename since the new value is negative. We have to handle
that otherwise we can't land this change.

On Mon, Jul 25, 2016, 11:18 Bjørn Forsman notifications@github.com wrote:

> IMHO, the old option name should still work, but give a warning and point
> to the new name. (Is that what rename.nix does?) As of now, it looks like
> an incompatible change.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/17210#issuecomment-234901542, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/AAHtg_qgCbSfXqIxAkPQsoRUqNbZRU_8ks5qZH9HgaJpZM4JTZXy
> .
