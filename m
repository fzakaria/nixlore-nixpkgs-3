From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Mon, 06 Aug 2018 19:49:31 +0000
Message-ID: <33219.c410831423@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-410831423
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee Hmm, yeah you're right, the `export` would break the second case. Without the export it won't serve its purpose at all, as a new shell won't pick it up.
