From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-fish: init at 6
Date: Sun, 24 Jun 2018 14:37:35 +0000
Message-ID: <42458.c399761285@nixpkgs.nixlore.dev>
In-Reply-To: <42458@nixpkgs.nixlore.dev>
References: <42458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42458#issuecomment-399761285
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil: Thank you for your feedback!
I've adjusted it to use `fetchFromGitHub` and ditch `pathsToLink` / `phases`.

The OMF install script copies / backs up some dotfiles, which (in my limited experience) seemed problematic given install phase `$HOME` pointed to `/homeless_shelter`.
Any ideas on that?
