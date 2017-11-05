From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 28
Date: Sun, 05 Nov 2017 10:38:54 +0000
Message-ID: <30959.c341963399@nixpkgs.nixlore.dev>
In-Reply-To: <30959@nixpkgs.nixlore.dev>
References: <30959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30959#issuecomment-341963399
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good, vcunat. Other distro bug trackers and source repos can prove
helpful to enumerate security patches we may need.
On Sun 5. Nov 2017 at 11:34, Vladimír Čunát <notifications@github.com>
wrote:

> We have a libc problem: https://nvd.nist.gov/vuln/detail/CVE-2017-15670
>
> Plan:
>
>    - pick just the patch for 17.09, and verify there aren't more missed
>    security patches
>    - on staging update to 2.26+stable directly, and get to
>    nixos-unstable* soon
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/30959#issuecomment-341963152>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAErrERBLoO3LiLVuJcyBM19bh7cuhxRks5szY8ZgaJpZM4QLB8y>
> .
>
