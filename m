From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: editable installation mode for multiple packages
Date: Thu, 27 Apr 2023 15:07:36 +0000
Message-ID: <11957.c1525867979@nixpkgs.nixlore.dev>
In-Reply-To: <11957@nixpkgs.nixlore.dev>
References: <11957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11957#issuecomment-1525867979
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, PEP 660 was accepted and is widely implemented, e.g. in pip, poetry, hatch and setuptools. Can we re-open this issue? I've seen a bunch of stuff with hatch and poetry2nix regarding develop/editable mode, but there's no documentation or discoverability.
