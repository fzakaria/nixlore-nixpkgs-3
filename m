From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme service: generate a CA for self-signed certificate
Date: Wed, 11 Apr 2018 15:34:22 +0000
Message-ID: <38372.c380496375@nixpkgs.nixlore.dev>
In-Reply-To: <38372@nixpkgs.nixlore.dev>
References: <38372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38372#issuecomment-380496375
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, why can't we just let simp_le do the certificate creation? Perhaps the
upstream issue should be that we can't use their stuff because of $reason?

On Wed, Apr 11, 2018 at 5:15 PM Nikolay Amiantov <notifications@github.com>
wrote:

> @dotlambda <https://github.com/dotlambda> I don't think this is an
> upstream issue -- they expect their own generated files to be there after
> all. We can patch the check but I liked the approach of making our
> self-signed certificates closer to the actual ones more -- no hard opinion
> here though.
>
> —
> You are receiving this because you commented.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/38372#issuecomment-380489509>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlnEgPFQz0KSAAytPrvcfNW0KyhCvks5tnh4cgaJpZM4TEvPF>
> .
>
