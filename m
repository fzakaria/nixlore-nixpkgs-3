From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP p11-kit: use meson
Date: Wed, 13 Nov 2019 13:26:49 +0000
Message-ID: <73341.c553403491@nixpkgs.nixlore.dev>
In-Reply-To: <73341@nixpkgs.nixlore.dev>
References: <73341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73341#issuecomment-553403491
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I like using meson, I have one worry though with these migrations. Because meson is needed it pushes the requirement on Python and packages such as setuptools increasingly lower in our dependency tree.
