From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Apache service module: allow compression
Date: Tue, 25 Aug 2015 08:33:39 +0000
Message-ID: <9407.c134523359@nixpkgs.nixlore.dev>
In-Reply-To: <9407@nixpkgs.nixlore.dev>
References: <9407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9407#issuecomment-134523359
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm :-1: on this because it's just too site-specific. It's a bunch of highly browser- and file type specific rules. That kind of site-specific policy really shouldn't be in a generic NixOS module.
