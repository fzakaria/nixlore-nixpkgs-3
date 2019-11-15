From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] denemo: add WrapGAppsHook
Date: Fri, 15 Nov 2019 00:55:11 +0000
Message-ID: <72903.c554158405@nixpkgs.nixlore.dev>
In-Reply-To: <72903@nixpkgs.nixlore.dev>
References: <72903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72903#issuecomment-554158405
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though, while at it, could you also clean up the package a bit. `gettext` and `pkgconfig` should move to `nativeBuildInputs` as well.
