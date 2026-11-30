From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Mon, 30 Nov 2026 15:53:27 +0000
Message-ID: <576743.c7283768277@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#issuecomment-7283768277
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130155327.IQmS7Z36AlyT7Kq8HiiDd4lOS3TDDGB-wWlYiAIGag4@z>

Thanks @teto for taking a look and for the feedback, that makes sense.

You are right about the grammars. mitos builds them with the helix recipe, but it pins its own revisions, so only about 45 of 303 are shared with helix. However, I would still like to ship mitos with all of them, like helix does. Without them, it has no syntax highlighting.

I agree the helix/mitos area would benefit from a committer who knows it and I would love to support that by maintaining mitos.

Any Ideas how we should proceed then?
