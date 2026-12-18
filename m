From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: allow uuid to be null
Date: Fri, 18 Dec 2026 12:06:39 +0000
Message-ID: <602985.c7839867896@nixpkgs.nixlore.dev>
In-Reply-To: <602985@nixpkgs.nixlore.dev>
References: <602985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602985#issuecomment-7839867896
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly thought this was a generalized mechanism for any of the options in `settings`. I've created a forgejo-runner patch to enable this behavior for `uuid_url`, I'll see if I can get a PR for the runner going.
