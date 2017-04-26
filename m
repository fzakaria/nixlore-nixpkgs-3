From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: switch to use the common make-disk-image.nix
Date: Wed, 26 Apr 2017 21:02:42 +0000
Message-ID: <25197.c297540357@nixpkgs.nixlore.dev>
In-Reply-To: <25197@nixpkgs.nixlore.dev>
References: <25197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25197#issuecomment-297540357
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens alright, so I guess in theory we should emulate that rounding logic in our (eventual) VM test for this image so we don't break it in future? Either way, @fadenb says the current state works, so I'm inclined to leave out all the arcane arithmetic until the issue presents itself again.

The change you're describing sounds straightforward but I'm reluctant to make changes that I can't test, so I'm inclined to leave it to someone who can test it.
