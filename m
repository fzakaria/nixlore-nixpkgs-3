From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Thu, 08 Oct 2020 22:11:54 +0000
Message-ID: <83630.c705850506@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-705850506
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased onto `staging`, fixed the merge conflict, and added `passthru.tests`. For the tests I had to use `overrideAttrs` as `makeSetupHook` has no direct support for this; I can't test locally because of the mass rebuild but I'm assuming it will work.
