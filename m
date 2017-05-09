From: "liamwigney" <liamwigney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: The option `services.gnome3.gnome-disks' defined in `/etc/nixos/configuration.nix' does not exist.
Date: Tue, 09 May 2017 09:21:26 +0000
Message-ID: <25606.c300109057@nixpkgs.nixlore.dev>
In-Reply-To: <25606@nixpkgs.nixlore.dev>
References: <25606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25606#issuecomment-300109057
X-GitHub-Login: liamwigney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh god that's embarrassing that I didn't notice that. Thank you!

> On 9 May 2017, at 6:40 pm, Piotr Bogdan <notifications@github.com> wrote:
>
> That looks to have been added only 3 days ago whereas c5badb1 is 6 days old and doesn't include that commit (am assuming your NixOS installation is based on c5badb1).
> Seems you might be on unstable channel so you would need to wait for it to update, you can check its status at http://howoldis.herokuapp.com/
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
