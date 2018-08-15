From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptask: remove usage of nonexistent function is_error
Date: Wed, 15 Aug 2018 09:11:40 +0000
Message-ID: <45051.c413140010@nixpkgs.nixlore.dev>
In-Reply-To: <45051@nixpkgs.nixlore.dev>
References: <45051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45051#issuecomment-413140010
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin failure looks unrelated, and I'm not sure this package is supported on MacOS. ofborg just tries it because `meta.platforms` is missing. It was never built on hydra.

@typetetris  while you're at it, could you add `meta.platforms = platforms.linux` ?
