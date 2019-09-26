From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: Add sandboxProfile
Date: Thu, 26 Sep 2019 22:58:51 +0000
Message-ID: <69576.c535716480@nixpkgs.nixlore.dev>
In-Reply-To: <69576@nixpkgs.nixlore.dev>
References: <69576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69576#issuecomment-535716480
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a new commit that uses `sandboxProfile`, but right now it's allowing complete filesystem access. I'll look into locking that down a bit later.
