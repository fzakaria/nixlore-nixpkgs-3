From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buku: Enabled tests and added shell completion
Date: Thu, 29 Jun 2017 19:56:02 +0000
Message-ID: <26968.c312086579@nixpkgs.nixlore.dev>
In-Reply-To: <26968@nixpkgs.nixlore.dev>
References: <26968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26968#issuecomment-312086579
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build on darwin, the dependency python3.6-cffi-1.10.0 fails on the tests, not buku itself, maybe this can be worked on in a separate PR.
