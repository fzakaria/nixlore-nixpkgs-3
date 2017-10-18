From: "ibor" <ibor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.csv - download link invalid (17.09)
Date: Wed, 18 Oct 2017 07:21:29 +0000
Message-ID: <30476.c337483013@nixpkgs.nixlore.dev>
In-Reply-To: <30476@nixpkgs.nixlore.dev>
References: <30476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30476#issuecomment-337483013
X-GitHub-Login: ibor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Chris00/ocaml-csv/releases lists source and release archives for most versions. For 1.7 it only provides the source archive (with a different checksum). That archive lacks e.g. setup.ml, which is used in our configuration phase. I asked the maintainer whether he can (re-)publish the original tarball: https://github.com/Chris00/ocaml-csv/issues/20
