From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom: add withDebug option
Date: Sun, 17 Jan 2021 16:36:41 +0000
Message-ID: <85490.c761840707@nixpkgs.nixlore.dev>
In-Reply-To: <85490@nixpkgs.nixlore.dev>
References: <85490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85490#issuecomment-761840707
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Alright, solved!

Not sure if the new maintainer @thiagokokada wants to review too?

Also, I'm still not quite sure if `debug` is the right/best argument name or if it should be `withDebug` or `enableDebug`. I'm happy to change it, but I would like it to follow some generic guideline if there exists one for this kind of arguments..
