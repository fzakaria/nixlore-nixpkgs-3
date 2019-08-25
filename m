From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow crashes on GPU
Date: Sun, 25 Aug 2019 23:51:47 +0000
Message-ID: <67257.c524674793@nixpkgs.nixlore.dev>
In-Reply-To: <67257@nixpkgs.nixlore.dev>
References: <67257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67257#issuecomment-524674793
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried running without LD_PRELOAD? tensorflow should have been fixed to work without it (and was a few weeks ago).
