From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make default config an argument default instead of using null check
Date: Sat, 09 Jul 2016 20:03:52 +0000
Message-ID: <16416.c231553125@nixpkgs.nixlore.dev>
In-Reply-To: <16416@nixpkgs.nixlore.dev>
References: <16416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16416#issuecomment-231553125
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any tie-breaker vote for this?

@zimbatm I combined the redundant comments and hoisted the `let` keyword to the previous line. Besides being what I consider good style, this shrinks the space taken which might make the fallback expression easier to read at a glance.
