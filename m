From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal builder: clean dist and other special files
Date: Mon, 30 Jun 2014 13:42:51 +0000
Message-ID: <3113.c47532517@nixpkgs.nixlore.dev>
In-Reply-To: <3113@nixpkgs.nixlore.dev>
References: <3113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3113#issuecomment-47532517
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1

IMHO, the `shouldClean` code is a little bizarre, really, and I'd rather not have that kind of hack'ish logic in the default builder.
