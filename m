From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When to rebase, and when not to?
Date: Tue, 11 Jul 2017 09:17:22 +0000
Message-ID: <27298.c314384644@nixpkgs.nixlore.dev>
In-Reply-To: <27298@nixpkgs.nixlore.dev>
References: <27298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27298#issuecomment-314384644
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO rebasing is not necessary (or even desirable for longer-lived branches, since it can obscure the real history). For example, we don't rebase the staging branch either.
