From: "tboettch" <tboettch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update stripHash documentation
Date: Wed, 22 Jun 2016 21:17:36 +0000
Message-ID: <16398.c227879666@nixpkgs.nixlore.dev>
In-Reply-To: <16398@nixpkgs.nixlore.dev>
References: <16398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16398#issuecomment-227879666
X-GitHub-Login: tboettch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, but I'm not familiar with the policy on changing library code like this. It's probably straightforward to find and update all call sites within nixpkgs, but what about any private packages relying on it?
