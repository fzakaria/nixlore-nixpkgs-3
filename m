From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: change texinfo bootstrap handling; texinfo, bash: simplify expressions
Date: Sun, 12 Aug 2018 07:01:19 +0000
Message-ID: <39457.c412323104@nixpkgs.nixlore.dev>
In-Reply-To: <39457@nixpkgs.nixlore.dev>
References: <39457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39457#issuecomment-412323104
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm. That's unfortunate. Reverting a809fdc8e1b0c1d49d40815d9bac0de27ddab5f1 fixes it, but it's a mass-rebuild.
