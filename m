From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 0.10.1 -> 0.11.0
Date: Wed, 12 Jul 2017 10:53:48 +0000
Message-ID: <27193.c314731285@nixpkgs.nixlore.dev>
In-Reply-To: <27193@nixpkgs.nixlore.dev>
References: <27193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27193#issuecomment-314731285
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for kind of hijacking this, qutebrowser upstream here :wink:

There's actually a discussion open about what support to drop in the next release (v1.0), see https://github.com/qutebrowser/qutebrowser/issues/2742 - would be great if someone can comment on it from NixOS' perspective, also for the other things I'm considering to drop.

And 👍 on packaging the new QtWebKit - others are doing the same (Fedora, Archlinux, soon Debian and Void), and it's a drop-in replacement with some >3 years of security fixes compared to the current one. Should I open an issue, or will @calvertvl do so?
