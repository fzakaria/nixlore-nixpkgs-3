From: "pingiun" <pingiun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-telegram-bot: fix vendored urllib patches
Date: Fri, 24 Jan 2020 22:07:47 +0000
Message-ID: <78434.c578321130@nixpkgs.nixlore.dev>
In-Reply-To: <78434@nixpkgs.nixlore.dev>
References: <78434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78434#issuecomment-578321130
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whats the motivation of this? I'm assuming some use case is broken?

The current package is broken, because the import of the vendored package fails. I'm currently looking at the upstream issue to see if I can fix it, but in the mean time this PR should be merged so the nixos package is unbroken
