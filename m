From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: fix crashes by bundling tevent
Date: Fri, 30 Sep 2016 19:26:44 +0000
Message-ID: <19062.c250831624@nixpkgs.nixlore.dev>
In-Reply-To: <19062@nixpkgs.nixlore.dev>
References: <19062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19062#issuecomment-250831624
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed along with a NixOS test and removal of ldb, tdb and ntdb as dependencies. (It appears ntdb was unused anyway.)
