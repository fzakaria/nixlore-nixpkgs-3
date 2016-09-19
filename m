From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: init at version 3.7
Date: Mon, 19 Sep 2016 20:27:11 +0000
Message-ID: <17975.c248115233@nixpkgs.nixlore.dev>
In-Reply-To: <17975@nixpkgs.nixlore.dev>
References: <17975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17975#issuecomment-248115233
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm  Hi Joachim,

Thank you for the review.

Sorry for the late answer, I was particularly busy currently.

I fixed the issues you mention :
- I replace  fetchgit by fetchurl directly from the official website. I avoided to use directly Bitbucket. On my side, bitbucket is flaky and often cause fetchFromBitbucket to fail at 20-25% rate 
- stack rotector flag has been removed. Optimisations flags are however needed.
