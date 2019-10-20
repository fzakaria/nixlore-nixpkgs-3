From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poppler_utils: 0.74.0 -> 0.79.0
Date: Sun, 20 Oct 2019 14:30:45 +0000
Message-ID: <60701.c544257679@nixpkgs.nixlore.dev>
In-Reply-To: <60701@nixpkgs.nixlore.dev>
References: <60701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60701#issuecomment-544257679
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That one is caused by race between this and https://github.com/NixOS/nixpkgs/pull/71046. We should revert this PR, as it is nowhere near ready.
