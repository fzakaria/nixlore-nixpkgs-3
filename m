From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] new package: clash
Date: Thu, 16 Oct 2014 12:01:32 +0000
Message-ID: <4548.c59350778@nixpkgs.nixlore.dev>
In-Reply-To: <4548@nixpkgs.nixlore.dev>
References: <4548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4548#issuecomment-59350778
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will probably need to wrap the binary with information on where to find packages at runtime. Peek at ghc-mod expression for example.
