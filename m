From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-review wip" fails intermittently
Date: Sat, 27 Jul 2019 09:39:12 +0000
Message-ID: <65459.c515670883@nixpkgs.nixlore.dev>
In-Reply-To: <65459@nixpkgs.nixlore.dev>
References: <65459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65459#issuecomment-515670883
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace, well I didn't know that it was considered an externally maintained tool. The reason I raised the issue is that its part of the [pull-request process/template](https://github.com/NixOS/nixpkgs/blob/master/.github/PULL_REQUEST_TEMPLATE.md).

I took a look at the [issues upstream](https://github.com/Mic92/nix-review/issues) but none seem to be the one I'm running into. Could you point out the issue that you're referring to?

I'm happy to raise this upstream if it hasn't already been.

Perhaps a note should be added to the pull request template to simply try the command again if there's a Python exception?
