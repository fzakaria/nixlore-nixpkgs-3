From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: Add oneOf, extension of either to a list of types
Date: Fri, 09 Aug 2019 09:44:43 +0000
Message-ID: <65728.c519855858@nixpkgs.nixlore.dev>
In-Reply-To: <65728@nixpkgs.nixlore.dev>
References: <65728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65728#issuecomment-519855858
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst I feel like `attrsOf [ x y z ]` isn't very clear, I'd probably interpret it as "attribute set of a list where the first type is x, second y, third z"
