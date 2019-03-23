From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bleachbit: 2.0 -> 2.2
Date: Sat, 23 Mar 2019 05:12:02 +0000
Message-ID: <58152.c475840289@nixpkgs.nixlore.dev>
In-Reply-To: <58152@nixpkgs.nixlore.dev>
References: <58152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58152#issuecomment-475840289
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 22 Mar 2019 21:42:55 -0700, worldofpeace <notifications@github.com> wrote:
> @dtzWill I think my comment on the mailing list appears to be different than what I communicated.
>
> For example I suggested to remove `wrapPython`not `gettext`. and said
> "Unneeded as it's done in mk-python-derivation.nix.".

...

Yes you are correct, I completely misread/misunderstood.

Sorry :3.  Pushed commit making the change, good call thanks! :)

>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/58152#issuecomment-475838947Non-text part: text/html
