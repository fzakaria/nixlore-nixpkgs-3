From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql parallel builds fail on Darwin
Date: Wed, 28 Nov 2018 00:43:02 +0000
Message-ID: <51093.c442274570@nixpkgs.nixlore.dev>
In-Reply-To: <51093@nixpkgs.nixlore.dev>
References: <51093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51093#issuecomment-442274570
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what you mean. It could indeed be something different, and if we see it again after disabling parallel builds I'm more than happy to be reverted, but I think it's worth a shot, given what @endgame says.
