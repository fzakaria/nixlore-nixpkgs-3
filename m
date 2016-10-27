From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.1.6 -> 5.1.8 for many CVEs:
Date: Thu, 27 Oct 2016 15:38:44 +0000
Message-ID: <19887.c256679613@nixpkgs.nixlore.dev>
In-Reply-To: <19887@nixpkgs.nixlore.dev>
References: <19887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19887#issuecomment-256679613
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thumbsup: at least it is building on my build server for this time, and
deleting that won't require rebuilding to test.

Thank you!

On Wed, Oct 26, 2016 at 5:57 PM Tuomas Tynkkynen notifications@github.com
wrote:

> ## _@dezgeg_ commented on this pull request.
> 
> In pkgs/applications/virtualization/virtualbox/default.nix
> https://github.com/NixOS/nixpkgs/pull/19887#pullrequestreview-5957039:
> 
> > @@ -81,7 +81,7 @@ in stdenv.mkDerivation {
> >    '';
> 
>    patches = optional enableHardening ./hardened.patch
> -    ++ [ ./libressl.patch ./qtx11extras.patch ];
> -    ++ [ ./qtx11extras.patch ];
> 
> You forgot to delete the patch file as well.
> 
> —
> You are receiving this because you were mentioned.
> 
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19887#pullrequestreview-5957039,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AAErrECP-FfymyGZYvxvNJvy91tjI5s0ks5q38zCgaJpZM4KhGzn
> .
