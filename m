From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Speed up `nix-env -i`
Date: Fri, 27 Feb 2015 23:21:16 +0000
Message-ID: <6594.c76491441@nixpkgs.nixlore.dev>
In-Reply-To: <6594@nixpkgs.nixlore.dev>
References: <6594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6594#issuecomment-76491441
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea! But can you open this issue on Nix instead? That's where the
nix-env code lives...

On Fri, Feb 27, 2015 at 11:33 PM Данило Глинський (Danylo Hlynskyi) <
notifications@github.com> wrote:

> Currently when you run
>
> nix-env -i chromium
>
> it waits for a long time. What about try nixos.pkgs.chromium as hotcheck,
> and if that fails, do the full search?
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6594.
