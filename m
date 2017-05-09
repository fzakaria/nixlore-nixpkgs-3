From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.xautolock: add module
Date: Tue, 09 May 2017 09:09:36 +0000
Message-ID: <25578.c300106316@nixpkgs.nixlore.dev>
In-Reply-To: <25578@nixpkgs.nixlore.dev>
References: <25578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25578#issuecomment-300106316
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

according to the man page it's xlock. Didn't know that, will add it as default :-)

> On 9. May 2017, at 10:43 AM, Jörg Thalheim <notifications@github.com> wrote:
>
> @Mic92 commented on this pull request.
>
> In nixos/modules/services/x11/xautolock.nix:
>
> > +            Whether to enable the notifier feature of xautolock.
> +            This publishes a notification before the autolock.
> +          '';
> +        };
> +
> +        time = mkOption {
> +          default = 15;
> +          type = types.int;
> +
> +          description = ''
> +            Idle time to wait until xautolock locks the computer.
> +          '';
> +        };
> +
> +        locker = mkOption {
> +          example = "i3lock -i /path/to/img";
> Is there a sane default locker option for instances i3lock?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
