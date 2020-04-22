From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Use qt5's mkDerivation in packages that otherwise crash
Date: Wed, 22 Apr 2020 20:24:50 +0000
Message-ID: <84673.c618020138@nixpkgs.nixlore.dev>
In-Reply-To: <84673@nixpkgs.nixlore.dev>
References: <84673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84673#issuecomment-618020138
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to have it on the record, copying my rant from IRC:

> the fact that qt's `mkDerivation` should be removed was acknowledged by Thomas
> since it does not bring almost any benefits compared to `wrapQtAppsHook` I see no reason to continue using it, especially if it is to be deprecated
> the fact that documentation promotes it is unfortunate but it is a documentation bug that can be rectified

but since you already did the work and we do not want to make you redo it, I agreed with merging this for now:

> I guess we can merge it now and then do a removing sprint
