From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Idris packages clean ups and updates
Date: Mon, 02 Jul 2018 09:50:08 +0000
Message-ID: <42861.c401740716@nixpkgs.nixlore.dev>
In-Reply-To: <42861@nixpkgs.nixlore.dev>
References: <42861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42861#issuecomment-401740716
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are `prelude` and `base` always build dependencies? I didn't think that it was necessary to depend on either of them.

Otherwise, looks like lots of good improvements. Thanks!
