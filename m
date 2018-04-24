From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Standardizing and documenting config options
Date: Tue, 24 Apr 2018 21:11:11 +0000
Message-ID: <39394.c384081336@nixpkgs.nixlore.dev>
In-Reply-To: <39394@nixpkgs.nixlore.dev>
References: <39394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39394#issuecomment-384081336
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the things you want are called use-flags, see discussions in #12877 and linked PRs. `allow` mechanism should be rewritten entirely as discussed #36229.
