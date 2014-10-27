From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-idris: update to version 0.9.15
Date: Mon, 27 Oct 2014 22:39:25 +0000
Message-ID: <4690.c60682343@nixpkgs.nixlore.dev>
In-Reply-To: <4690@nixpkgs.nixlore.dev>
References: <4690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4690#issuecomment-60682343
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is really weird about this expression. Idris doesn't declare a dependency on language-java. Why is that library still passed as a build input?
