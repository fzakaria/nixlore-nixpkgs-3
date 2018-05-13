From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: remove liblapackWithAtlas dependency
Date: Sun, 13 May 2018 18:18:30 +0000
Message-ID: <40430.c388645799@nixpkgs.nixlore.dev>
In-Reply-To: <40430@nixpkgs.nixlore.dev>
References: <40430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40430#issuecomment-388645799
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I missed the `--enable-lapack` option. Weird that it didn't complain. That should be removed if we no longer use lapack -- @symphorien should I open another PR to remove that option?

We could also make it optional, but theres not much point in doing that if nobody uses it or even knows what it does.
