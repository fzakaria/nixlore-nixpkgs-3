From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package: klaus + dependencies
Date: Sun, 28 Jun 2015 19:10:52 +0000
Message-ID: <8526.c116316528@nixpkgs.nixlore.dev>
In-Reply-To: <8526@nixpkgs.nixlore.dev>
References: <8526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8526#issuecomment-116316528
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone please have a look?

@jagajaga maybe you?

The point is: With `buildInputs` as dependency list, this results in a runtime error. With `propagatedBuildInputs` though, it works. I know that `propagatedBuildInputs` shouldn't be used here, am I right?

So... how to tackle this?
