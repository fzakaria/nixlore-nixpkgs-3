From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't substitute packages in comments
Date: Wed, 05 Dec 2018 17:30:31 +0000
Message-ID: <51574.c444571887@nixpkgs.nixlore.dev>
In-Reply-To: <51574@nixpkgs.nixlore.dev>
References: <51574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51574#issuecomment-444571887
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's not really a way for nix to know the line is actually a comment. To nix `phpOptions` just a string. What's considered a comment depends on the language, not all languages use `#` for comments. To «fix» this strings would need to how they're meant to be used, or what language they are in other words.

Though it's sure is a gotcha which isn't immediately obvious :laughing:
