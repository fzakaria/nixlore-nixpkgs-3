From: "rezadoz" <rezadoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tagstudio: init at 9.6.4
Date: Mon, 21 Dec 2026 02:00:55 +0000
Message-ID: <599571.c7899166898@nixpkgs.nixlore.dev>
In-Reply-To: <599571@nixpkgs.nixlore.dev>
References: <599571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599571#issuecomment-7899166898
X-GitHub-Login: rezadoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Malix-Labs Thanks for the review! Applied all three suggestions (qtwayland now Linux-only, dropped downloadPage, platforms → lib.platforms.linux) and folded them into the init commit.
