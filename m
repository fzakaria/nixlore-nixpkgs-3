From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs packages update: 2019-04-08
Date: Mon, 08 Apr 2019 22:55:00 +0000
Message-ID: <59153.c481037264@nixpkgs.nixlore.dev>
In-Reply-To: <59153@nixpkgs.nixlore.dev>
References: <59153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59153#issuecomment-481037264
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Robert Helgesson <notifications@github.com> writes:

> Very nice! I'm wondering whether it is considered poor form to backport these packages to NixOS stable? The latest generation in 19.03 seem to be from 2019-01-03, which is quite old…

I am not sure but I would rather not do that. The update is potentially non-backward-compatible. e.g., magit popups has been rewritten to transient which broke all my custom-defined magit commands.
