From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: add missing libs and clean up
Date: Sat, 24 Jan 2015 15:19:59 +0000
Message-ID: <5907.c71321860@nixpkgs.nixlore.dev>
In-Reply-To: <5907@nixpkgs.nixlore.dev>
References: <5907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5907#issuecomment-71321860
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you introduce stdenv.lib to the metas block and remove that prefix from its attrs, i.e. `meta = with stdenv.lib; {`
