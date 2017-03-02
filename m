From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logcheck: 1.3.17 -> 1.3.18
Date: Thu, 02 Mar 2017 22:27:37 +0000
Message-ID: <23317.c283803026@nixpkgs.nixlore.dev>
In-Reply-To: <23317@nixpkgs.nixlore.dev>
References: <23317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23317#issuecomment-283803026
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm that is weird but ok.

Sent from my iphone

On Mar 2, 2017, 3:20 PM -0600, Bjørn Forsman <notifications@github.com>, wrote:
>
> @bjornfor commented on this pull request.
>
>
> In pkgs/tools/system/logcheck/default.nix (https://github.com/NixOS/nixpkgs/pull/23317#discussion_r104032555):
>
> > @@ -1,13 +1,12 @@ { stdenv, fetchurl, lockfileProgs, perl, mimeConstruct }: stdenv.mkDerivation rec { - _name = "logcheck"; - version = "1.3.17"; - name = "${_name}-${version}"; + version = "1.3.18"; + name = "logcheck_${version}";
>
> The hyphen is needed for Nix to know what part of "name" is the package name and what is the version number.
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/23317#discussion_r104032555), or mute the thread (https://github.com/notifications/unsubscribe-auth/AAHL77yn7aS_V_7gw6RMqVanyYiO8CANks5rhzKGgaJpZM4MPIfJ).
>
>
>
