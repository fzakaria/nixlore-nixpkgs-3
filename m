From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos stage-1: wait for resume devices to appear
Date: Mon, 25 Jul 2016 16:01:12 +0000
Message-ID: <17100.c234998106@nixpkgs.nixlore.dev>
In-Reply-To: <17100@nixpkgs.nixlore.dev>
References: <17100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17100#issuecomment-234998106
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you make this commit be minimal? Looks like you moved some functions around so it's hard to tell what changed. If you really want to move those, do it in a separate "cleanup" commit.
