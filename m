From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix directory creation
Date: Thu, 16 Jul 2020 09:39:18 +0000
Message-ID: <81104.c659298609@nixpkgs.nixlore.dev>
In-Reply-To: <81104@nixpkgs.nixlore.dev>
References: <81104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81104#issuecomment-659298609
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After switching to unstable (from 20.03) I get the following error, which I believe is caused by this change.

Indeed, after reverting this commit, transmission works again.
