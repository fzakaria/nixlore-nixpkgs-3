From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mass-replace_`license_=3D_"foo"`_with_licenses.=E2=80=A6?=
Date: Thu, 19 Jun 2014 07:44:59 +0000
Message-ID: <2999.c46532342@nixpkgs.nixlore.dev>
In-Reply-To: <2999@nixpkgs.nixlore.dev>
References: <2999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2999#issuecomment-46532342
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem with using an external link is that it's often not possible to do easily: sometimes licenses are only in source file headers (do we link to some random file?) or inside tarballs (do we link to the tarball? Do we update with each version? We don't really want to download the whole thing to read the license). It's also not great for tools &c. It's not a big problem though, it just seems less convenient for the user to have to chase up the license themselves.
