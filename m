From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/fail2ban: various fixes
Date: Wed, 23 Dec 2026 12:13:57 +0000
Message-ID: <605958.c7992124548@nixpkgs.nixlore.dev>
In-Reply-To: <605958@nixpkgs.nixlore.dev>
References: <605958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605958#issuecomment-7992124548
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a particular reason why the list to multi-line string logic was only enabled for the filters?

Well for example the `settings.ports` option is a list, but uses comma-separated values (there are probably more like this?). I haven't dug _deeply_ into `configparser` or `fail2ban`'s options, merely just tried to scratch my own itch.
