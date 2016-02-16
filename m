From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pijul is broken in every version - source repo disappeared
Date: Tue, 16 Feb 2016 00:59:56 +0000
Message-ID: <12924.c184461118@nixpkgs.nixlore.dev>
In-Reply-To: <12924@nixpkgs.nixlore.dev>
References: <12924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12924#issuecomment-184461118
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it looks like `fetch-cargo-deps` already takes `$src` as a parameter `src=$(realpath $1)`. Maybe my suspicion is wrong?
