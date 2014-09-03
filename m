From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stop binutils from trying to build on Darwin
Date: Wed, 03 Sep 2014 16:14:04 +0000
Message-ID: <3465.c54321745@nixpkgs.nixlore.dev>
In-Reply-To: <3465@nixpkgs.nixlore.dev>
References: <3465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3465#issuecomment-54321745
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just set binutils' meta.platforms to not include Darwin?
