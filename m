From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.16.0 -> 1.18.0
Date: Tue, 23 Apr 2019 04:20:18 +0000
Message-ID: <60060.c485637878@nixpkgs.nixlore.dev>
In-Reply-To: <60060@nixpkgs.nixlore.dev>
References: <60060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60060#issuecomment-485637878
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 22 Apr 2019 20:56:51 -0700, Wael Nasreddine <notifications@github.com> wrote:
> kalbasit commented on this pull request.
>
>
>
> > @@ -63,4 +65,3 @@
>   	g_ptr_array_add (argv, "--use-blacklist");
>   	g_ptr_array_add (argv, (char *) arg1);
>
> - 	va_start (ap, arg1);
>
> is this an accidental removal?

Yes and no :).

I did not set out to remove this, and I'm not sure I'm aware it was
removed.

Even so, it wasn't quite "accidental" in that AFAICT it was simply
determined not useful when I generated the patch :).
Perhaps different settings were used previously, but it applies
so I'm inclined to think it's alright.

The next line is still the same, however, so I think if you'd prefer
we can touchup the patch to keep it.

>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/60060#pullrequestreview-229339300Non-text part: text/html
