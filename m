From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Thu, 25 May 2017 21:49:02 +0000
Message-ID: <24786.c304134106@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#issuecomment-304134106
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It comes from `/etc/shells` (`man 5 shells`) that is supposed to contain the list of all authorised shells. Historically I think that it was introduced for `chsh` but it's possible other tools are also depending on it.
