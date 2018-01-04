From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mendeley: misc cleanup/fixes
Date: Thu, 04 Jan 2018 17:39:07 +0000
Message-ID: <33396.c355348107@nixpkgs.nixlore.dev>
In-Reply-To: <33396@nixpkgs.nixlore.dev>
References: <33396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33396#issuecomment-355348107
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you run into any issues without that flag?

On Jan 4, 2018 6:33 PM, "Will Dietz" <notifications@github.com> wrote:

> *@dtzWill* commented on this pull request.
> ------------------------------
>
> In pkgs/applications/office/mendeley/default.nix
> <https://github.com/NixOS/nixpkgs/pull/33396#discussion_r159711030>:
>
> > @@ -110,6 +118,7 @@ stdenv.mkDerivation {
>
>      wrapProgram $out/bin/mendeleydesktop \
>        --add-flags "--unix-distro-build" \
> +      --set QTWEBENGINE_DISABLE_SANDBOX 1 \
>
> Not sure, to be honest. glibc update, maybe?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/33396#discussion_r159711030>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAm_dKq9MUou13MwzGceQRR4N77xTVB6ks5tHQtvgaJpZM4RSOLa>
> .
>
