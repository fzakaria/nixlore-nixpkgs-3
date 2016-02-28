From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `giomodule.cache` conflict / collision
Date: Sun, 28 Feb 2016 11:03:45 +0000
Message-ID: <13488.c189840739@nixpkgs.nixlore.dev>
In-Reply-To: <13488@nixpkgs.nixlore.dev>
References: <13488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13488#issuecomment-189840739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: do you know if `giomodule.cache` is of any use in our model?

I think we always compose by setting `$GIO_EXTRA_MODULES`,  either by hand or by `wrapGAppsHook`.
