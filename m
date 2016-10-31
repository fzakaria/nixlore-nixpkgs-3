From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Coq: 8.5pl2 -> 8.5pl3
Date: Mon, 31 Oct 2016 19:15:36 +0000
Message-ID: <20025.c257391661@nixpkgs.nixlore.dev>
In-Reply-To: <20025@nixpkgs.nixlore.dev>
References: <20025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20025#issuecomment-257391661
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @vbgl , can you please make 8.5pl1 and 8.5pl2 still available for the time being under different names?  Not every Coq dependency is automatically compatible with pl3.  For example, when Nix upgraded me to pl2, the project I was working on broke because the dependencies hadn't been updated yet.

So I'd love to have a way to build and use pl3, but I'm not ready for Coq to automatically be switched over to pl3 until everything else is ready for it.
