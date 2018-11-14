From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Wed, 14 Nov 2018 14:06:19 +0000
Message-ID: <45950.c438673132@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438673132
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses `propagatedUserEnvPkgs` hack. We should probably create a module
instead.

On Wed, 14 Nov 2018, 14:59 Tor Hedin Brønner <notifications@github.com
wrote:

> Installing polari to systemPackages instead of with nix-env solved the
> problem for some reason.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438670872>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AArCY3dYrzcYwvWUyUqJY3Mpo38W1IvBks5uvCG1gaJpZM4WWraN>
> .
>
