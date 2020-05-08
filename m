From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `beforePlugins` removed from vim-utils causes issues for some vim plugins
Date: Fri, 08 May 2020 06:54:53 +0000
Message-ID: <86849.c625667080@nixpkgs.nixlore.dev>
In-Reply-To: <86849@nixpkgs.nixlore.dev>
References: <86849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86849#issuecomment-625667080
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau like you said the removal of the option can be considered a regression from 19.03. It’s probably okay to backport it.
