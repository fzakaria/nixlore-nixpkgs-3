From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds antimony 0.8.0b CAD program
Date: Tue, 02 Jun 2015 09:00:39 +0000
Message-ID: <8094.c107874085@nixpkgs.nixlore.dev>
In-Reply-To: <8094@nixpkgs.nixlore.dev>
References: <8094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8094#issuecomment-107874085
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd consider using `qt5` and `python3` so as to keep dependency bloat minimal, as nixos moves on.
I also think, you can force-push to your previous branch to update this PR. Maybe update the title as well.
Could a maintainer please tag this (or the PR replacing this) for `15.06`?
