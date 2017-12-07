From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex does't work if git is not in the path
Date: Thu, 07 Dec 2017 00:41:29 +0000
Message-ID: <32011.c349823148@nixpkgs.nixlore.dev>
In-Reply-To: <32011@nixpkgs.nixlore.dev>
References: <32011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32011#issuecomment-349823148
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any advantage over putting `gitMinimal` into `propagatedBuildInputs`.
