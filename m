From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: make lightdm the default
Date: Mon, 27 Aug 2018 23:14:16 +0000
Message-ID: <30890.c416398727@nixpkgs.nixlore.dev>
In-Reply-To: <30890@nixpkgs.nixlore.dev>
References: <30890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30890#issuecomment-416398727
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also note that currently lightdm test is not part of the tested release (which it probably should if it were to become default dm).

I also think it should become part of the tested release, otherwise when (not if!) it breaks, it won't be caught.

AFAICT this should be the only blocker for merging, objections?
