From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add grip python package
Date: Wed, 28 Sep 2016 20:49:40 +0000
Message-ID: <19019.c250295312@nixpkgs.nixlore.dev>
In-Reply-To: <19019@nixpkgs.nixlore.dev>
References: <19019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19019#issuecomment-250295312
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 see https://github.com/NixOS/nixpkgs/pull/19019#pullrequestreview-1879203
As a bit of background. With Python we prefer to run the tests. The build reported it didn't find any tests. That can be because there aren't any, or because it just couldn't locate them. In the latter case the checkPhase needs to be fixed. And in the former, we explicitly disable the tests.
