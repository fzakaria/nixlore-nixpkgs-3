From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Tue, 13 Mar 2018 23:26:43 +0000
Message-ID: <36893.c372853060@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-372853060
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There will be a lot of packages with missing `meson`. I also removed `gobjectIntrospection` from `libsoup`’s `propagatedBuildInputs`, so it might be needed in more places.

I also merged https://github.com/NixOS/nixpkgs/pull/35513 and #36326, which are necessary for more complex meson projects.

Anyway, we now have a Hydra jobset https://hydra.nixos.org/jobset/nixpkgs/gnome so hopefully this will go faster.
