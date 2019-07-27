From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-review wip" fails intermittently
Date: Sat, 27 Jul 2019 10:15:58 +0000
Message-ID: <65459.c515673072@nixpkgs.nixlore.dev>
In-Reply-To: <65459@nixpkgs.nixlore.dev>
References: <65459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65459#issuecomment-515673072
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> well I didn't know that it was considered an externally maintained tool. The reason I raised the issue is that its part of the pull-request process/template.

Yeah I think it would be best to transfer the issue there, since the source isn't in this repo.

> Perhaps a note should be added to the pull request template to simply try the command again if there's a Python exception?

I think I might have noticed this occasionally, but I think it's a problem if a program is regularly encountering an exception.
