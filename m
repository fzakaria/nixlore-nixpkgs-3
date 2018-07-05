From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add option to use nix output hash as tag
Date: Thu, 05 Jul 2018 14:16:06 +0000
Message-ID: <42781.c402736825@nixpkgs.nixlore.dev>
In-Reply-To: <42781@nixpkgs.nixlore.dev>
References: <42781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42781#issuecomment-402736825
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Referring to the output hash by string splitting in bash seems kind of wrong. I could have sworn there was a builtin or library function that already does that, but I couldn’t find anything.

> I don't mind if we break backward-compatibility so it could happen if tag is null

I’d prefer that, combined with good function docs.
