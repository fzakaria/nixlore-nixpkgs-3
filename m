From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build useful docker images on OS X (darwin)
Date: Tue, 30 Aug 2016 16:44:14 +0000
Message-ID: <16696.c243502446@nixpkgs.nixlore.dev>
In-Reply-To: <16696@nixpkgs.nixlore.dev>
References: <16696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16696#issuecomment-243502446
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would actually expect that `dockerTools.buildImage` to raise an error that you can not build on darwin platforms.
