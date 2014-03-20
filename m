From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for reloadable services
Date: Thu, 20 Mar 2014 08:03:28 +0000
Message-ID: <1988.c38142657@nixpkgs.nixlore.dev>
In-Reply-To: <1988@nixpkgs.nixlore.dev>
References: <1988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1988#issuecomment-38142657
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a flag `reloadIfChanged` a few days ago (on an unpushed branch). This will cause a changed services to be reloaded rather than restarted. In conjunction with `restartTriggers`, that should do what you need.
