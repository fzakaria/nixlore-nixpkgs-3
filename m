From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add sup expression
Date: Tue, 11 Jun 2013 04:13:44 +0000
Message-ID: <610.c19241989@nixpkgs.nixlore.dev>
In-Reply-To: <610@nixpkgs.nixlore.dev>
References: <610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610#issuecomment-19241989
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. If you've tested it on a few platforms, you might consider adding a `platforms = stdenv.lib.platforms.unix` to the meta attribue, and then (IIRC) hydra will pick it up and test it.
