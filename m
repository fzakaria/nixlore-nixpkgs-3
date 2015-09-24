From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS installer (14.12): reconfiguration requires network due to (sic!) manual rebuild
Date: Thu, 24 Sep 2015 10:48:27 +0000
Message-ID: <10036.c142889791@nixpkgs.nixlore.dev>
In-Reply-To: <10036@nixpkgs.nixlore.dev>
References: <10036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10036#issuecomment-142889791
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is generally caused by option descriptions depending on option values, which is generally a bad idea.

Note that it _is_ possible to disable the manual entirely.
