From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: remove local-fs.target, which was accidentially added to systemd 243
Date: Mon, 23 Sep 2019 11:35:19 +0000
Message-ID: <69253.c534061278@nixpkgs.nixlore.dev>
In-Reply-To: <69253@nixpkgs.nixlore.dev>
References: <69253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69253#issuecomment-534061278
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/69284 and https://github.com/NixOS/nixpkgs/pull/69285 merged in, let's close this PR.

I'll reopen a rebased PR similar to this one, gradually reducing the amount of patches - We can then decide on whether we'll merge that in as-is to keep the history, or squash together.
