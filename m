From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Thu, 16 Apr 2020 14:30:50 +0000
Message-ID: <85368.c614689812@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-614689812
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Jörg Thalheim <notifications@github.com> writes:
> See also #85371
> This works, but produces a warning. If we can do it without the warning, I think that would be fine for /home. I still don't think we need /srv by default.

Maybe not, but it also does not really hurt to have it and I don't want to miss future changes that are applied to this file.
