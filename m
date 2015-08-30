From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Sun, 30 Aug 2015 00:12:03 +0000
Message-ID: <9073.c136064979@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-136064979
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But then, if you want updates, you have to have some update logic. If
you don't want updates, why automate something that is run exactly once.

I'd say `vcsh` (possibly with `mr`) is a much better solution than any
of these here if you don't want to functionally generate configuration
files.
