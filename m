From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taffybar/Haskell GI packages broken
Date: Thu, 20 Jun 2019 07:10:36 +0000
Message-ID: <63500.c503906006@nixpkgs.nixlore.dev>
In-Reply-To: <63500@nixpkgs.nixlore.dev>
References: <63500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63500#issuecomment-503906006
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are versions for hackage packages that do not appear in stackage selected?Is the latest version simply always used?

Yes. The latest version is always included in Nixpkgs, and for non-Stackage packages that is also the default version.

> Seems like a good possible short term solution might be to simply use a slightly older version of taffybar (e.g. 3.1.2) which did seem to work with the previous package set.

Yes, that seems like a good idea.
