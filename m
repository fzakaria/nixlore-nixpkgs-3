From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinality breaks some fonts in Firefox
Date: Fri, 21 Jun 2013 19:56:16 +0000
Message-ID: <663.c19837311@nixpkgs.nixlore.dev>
In-Reply-To: <663@nixpkgs.nixlore.dev>
References: <663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/663#issuecomment-19837311
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's without system cairo.

If this patch causes a regression in a major package like Firefox, I'd say it _is_ a reason for disabling it. We're not talking about an obscure piece of software here...
