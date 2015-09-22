From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos networking: add vswitch option
Date: Tue, 22 Sep 2015 14:02:50 +0000
Message-ID: <10000.c142298046@nixpkgs.nixlore.dev>
In-Reply-To: <10000@nixpkgs.nixlore.dev>
References: <10000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10000#issuecomment-142298046
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should _only_ add this to the networkd implementation, given that the "scripted" implementation is on the way out. (Adding more code will just create a maintenance problem.)
