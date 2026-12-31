From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann-dash: remove
Date: Thu, 31 Dec 2026 02:43:55 +0000
Message-ID: <602646.c8242139374@nixpkgs.nixlore.dev>
In-Reply-To: <602646@nixpkgs.nixlore.dev>
References: <602646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602646#issuecomment-8242139374
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231024355.C4i8kQMu0P-A0GYG93ULQHnYMfzKE05016wr_5SGpuI@z>

> There hasn't been a tagged release in a literal decade.

I just tried running the current 0.2.14 package (from 2017!) and it crashes on `GET /`: webrick hits `undefined method 'tainted?'`.

Nobody seems to have filed an issue about it being broken for years, so I'm guessing nobody's actually using it.

Let's just remove it. cc maintainer @nicknovitski
