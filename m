From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The setup-hook of Qt5 add unwanted dependencies to packages.
Date: Wed, 24 Jun 2015 12:31:37 +0000
Message-ID: <8483.c114850650@nixpkgs.nixlore.dev>
In-Reply-To: <8483@nixpkgs.nixlore.dev>
References: <8483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8483#issuecomment-114850650
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree. If `propagated*` introduces dependency bloat, then it should not be used. Depending on (say) `qtwebkit` when you don't use it sounds pretty bad.
