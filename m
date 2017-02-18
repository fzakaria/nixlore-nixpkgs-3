From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add a function to filter sources by regular expressions.
Date: Sat, 18 Feb 2017 13:47:16 +0000
Message-ID: <22912.c280846572@nixpkgs.nixlore.dev>
In-Reply-To: <22912@nixpkgs.nixlore.dev>
References: <22912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22912#issuecomment-280846572
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a huge fan of `concatStringsSep "|" ` because that breaks when users use `|` in their own regex. If speed becomes an issue I think we should move this to `builtins`. What do you think?
