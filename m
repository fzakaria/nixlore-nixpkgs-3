From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot find nix.useSandbox
Date: Wed, 29 Jun 2016 16:25:19 +0000
Message-ID: <15112.c229410561@nixpkgs.nixlore.dev>
In-Reply-To: <15112@nixpkgs.nixlore.dev>
References: <15112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15112#issuecomment-229410561
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might "postpone" parts of the commit (partially revert it for now), as the old option naming is accepted by all nix(os) versions, but it would be a complication and it wouldn't avoid inconsistency at some point anyway.
