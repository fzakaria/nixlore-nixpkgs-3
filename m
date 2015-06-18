From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC is too big
Date: Thu, 18 Jun 2015 18:16:56 +0000
Message-ID: <8390.c113244834@nixpkgs.nixlore.dev>
In-Reply-To: <8390@nixpkgs.nixlore.dev>
References: <8390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8390#issuecomment-113244834
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I guess you generally want static linking to prevent a runtime dependency on GHC :-)

@peti Two versions is not as bad as I thought, though of course you need to multiply it by the number of Nixpkgs jobset (master, staging, release branches...).
