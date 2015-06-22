From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.daemonNiceLevel has no effect on nix-daemon
Date: Mon, 22 Jun 2015 11:02:13 +0000
Message-ID: <8303.c114066786@nixpkgs.nixlore.dev>
In-Reply-To: <8303@nixpkgs.nixlore.dev>
References: <8303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8303#issuecomment-114066786
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I screwed up: I assigned niceness "20", which is invalid. Changing that value to "19" remedied the issue.
