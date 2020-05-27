From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Misleading comment in configuration.nix
Date: Wed, 27 May 2020 20:24:05 +0000
Message-ID: <88948.c634919445@nixpkgs.nixlore.dev>
In-Reply-To: <88948@nixpkgs.nixlore.dev>
References: <88948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88948#issuecomment-634919445
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 thank you for the clarification. The description that you linked to is _much_ more clear than the comment in configuration.nix, which leads the reader to believe that this setting is meant to be changed regularly (as noted in https://github.com/NixOS/nixpkgs/pull/74138, which you linked to).

I think that this is a documentation bug. (IMHO, any time I see something like "`Did you read the comment?`", which is also in configuration.nix, that's a bad doc smell.)

Closing this in favor of https://github.com/NixOS/nixpkgs/pull/74138.
