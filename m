From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't rebuild with the manual: "The manual appears to depend on the location of Nixpkgs" ...
Date: Sat, 05 Apr 2014 17:26:58 +0000
Message-ID: <1898.c39644951@nixpkgs.nixlore.dev>
In-Reply-To: <1898@nixpkgs.nixlore.dev>
References: <1898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1898#issuecomment-39644951
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Any ideas here? Seems like it might be something that could be fixed by tweaking symlink semantics in path lookup...
