From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python urllib3 build cripples metadata
Date: Tue, 16 Oct 2018 11:08:53 +0000
Message-ID: <46318.c430196659@nixpkgs.nixlore.dev>
In-Reply-To: <46318@nixpkgs.nixlore.dev>
References: <46318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46318#issuecomment-430196659
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I learned more than I wanted to about python packaging. I've made a small local change following hints in the thread I linked, and I've got urllib3 generating what appears to be correct `METADATA` now. It looks like an upstream issue with `urllib3`.

I'll do some additional looking tomorrow and file an Issue or send a PR for urllib3.

In the meantime, should we install via the other method to workaround for nixpkgs?
