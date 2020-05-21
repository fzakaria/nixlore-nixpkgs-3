From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bazarr
Date: Thu, 21 May 2020 08:56:05 +0000
Message-ID: <87495.c631970488@nixpkgs.nixlore.dev>
In-Reply-To: <87495@nixpkgs.nixlore.dev>
References: <87495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87495#issuecomment-631970488
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor thanks for the review!

I made the following changes:

- rebased on master
- addressed review comments
- added `passthru.tests`
- added checks to only create `bazarr` user / group if required
