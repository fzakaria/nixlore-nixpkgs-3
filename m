From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apache: Replace port option by listen option
Date: Wed, 28 Jan 2015 12:52:46 +0000
Message-ID: <5964.c71830139@nixpkgs.nixlore.dev>
In-Reply-To: <5964@nixpkgs.nixlore.dev>
References: <5964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5964#issuecomment-71830139
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it would be too hard to maintain backwards compatibility for `port`, it's basically a one-liner to map it to `listen`. I would call the option `listenOn` instead of `listen` BTW.
