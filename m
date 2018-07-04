From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The tarball job doesn't fit memory anymore
Date: Wed, 04 Jul 2018 13:54:53 +0000
Message-ID: <43015.c402486273@nixpkgs.nixlore.dev>
In-Reply-To: <43015@nixpkgs.nixlore.dev>
References: <43015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43015#issuecomment-402486273
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that commit is certainly bound to increase memory use; `overrideScope` is a somewhat expensive operation. It's not going to increase memory use by a *lot* though.
