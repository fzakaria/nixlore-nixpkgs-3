From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.28.0 -> 3.30.0, sqlite-analyzer: 3.28.0 -> 3.30.0, resolves #70127 and #68583
Date: Thu, 17 Oct 2019 12:34:19 +0000
Message-ID: <70593.c543153197@nixpkgs.nixlore.dev>
In-Reply-To: <70593@nixpkgs.nixlore.dev>
References: <70593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70593#issuecomment-543153197
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivan: Thanks for pointing that out.  I briefly looked around and it also does not seem like there is an issue filed with sqlalchemy yet, so it might take a little while. Also because the failure actually looks like some more significant change has happened.

I don't think this issue is too high severity, but since we're at it, maybe we can go with a backported fix like in: https://github.com/d-goldin/nixpkgs/commit/3958e0220e4352bee0507bd24f6e2b4275a423a8

I ran sqlalchemy and apsw against it, and it seemed to pass the tests fine.
