From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests: Reraise exceptions in subtests so they stop the test
Date: Thu, 30 Apr 2020 19:47:54 +0000
Message-ID: <79328.c622068958@nixpkgs.nixlore.dev>
In-Reply-To: <79328@nixpkgs.nixlore.dev>
References: <79328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79328#issuecomment-622068958
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled more than once into python tests failing in a previous subtests, while I was staring at the later (still running) output.

As this doesn't change semantics of passing tests, and as tests run isolated, I don't have any strong objections against this.
