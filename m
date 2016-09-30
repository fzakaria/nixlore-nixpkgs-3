From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: add an option to install the C source
Date: Fri, 30 Sep 2016 13:14:07 +0000
Message-ID: <18985.c250741160@nixpkgs.nixlore.dev>
In-Reply-To: <18985@nixpkgs.nixlore.dev>
References: <18985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18985#issuecomment-250741160
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@binarin that trailing c is taking a .el and making a .elc. That is the
expected behavior.

On Sep 30, 2016 8:46 AM, "Alexey Lebedeff" notifications@github.com wrote:

> ## _@binarin_ requested changes on this pull request.
> 
> In pkgs/build-support/emacs/wrapper.nix
> https://github.com/NixOS/nixpkgs/pull/18985#pullrequestreview-2318936:
> 
> > @@ -85,13 +85,14 @@ stdenv.mkDerivation {
> >       done
> 
> ```
>   siteStart="$out/share/emacs/site-lisp/site-start.el"
> ```
> -     siteStartByteCompiled="$siteStart"c
> 
> trailing c
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/18985#pullrequestreview-2318936,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AAXVmoAjH0g7R8qkmb8655j0P-53vUmAks5qvQSNgaJpZM4KG_-p
> .
