From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/manual: document auto-login
Date: Fri, 15 Mar 2019 14:55:18 +0000
Message-ID: <57561.c473317752@nixpkgs.nixlore.dev>
In-Reply-To: <57561@nixpkgs.nixlore.dev>
References: <57561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57561#issuecomment-473317752
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defaults being set automatically makes sense.

Of course auto-login is something that should be enabled manually.

Unlike a lot of other options in the manual, I'd argue that auto-login is not something many users would know about. Therefore, unlike nginx etc, users would not know to look for it if it was not easily discoverable in the manual

I think it's placement after the window manager & desktop environment section should make it very discoverable for new users.
