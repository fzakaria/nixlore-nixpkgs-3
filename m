From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/activation for users in a nixos-upgrade.service
Date: Tue, 02 Oct 2018 10:17:36 +0000
Message-ID: <47648.c426222486@nixpkgs.nixlore.dev>
In-Reply-To: <47648@nixpkgs.nixlore.dev>
References: <47648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47648#issuecomment-426222486
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about this feature until now, so I couldn't test confirm that it works properly, sorry.

I guess the easiest workaround would be to specify `/run/wrappers/bin/su` (or preferably `config.security.wrapperDir` as `su` requires a `setuid` wrapper to work properly, right?
