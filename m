From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esy: init at 0.6.2 WIP
Date: Sat, 22 Aug 2020 22:29:28 +0000
Message-ID: <85835.c678703008@nixpkgs.nixlore.dev>
In-Reply-To: <85835@nixpkgs.nixlore.dev>
References: <85835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85835#issuecomment-678703008
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lobre, yes, with my changes esy looks to be working properly. Since its using an fhs user env, all of the opam packages that hardcode to using `/bin/bash` just work. I can get this PR squashed into a clean commit and re-pr.
