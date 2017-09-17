From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 20:02:38 +0000
Message-ID: <27340.c330079470@nixpkgs.nixlore.dev>
In-Reply-To: <27340@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#issuecomment-330079470
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I should say, safe in terms of what the Nix evaluator will do, the module could of course copy stuff in a different way (including it in `writeText` or what have you).
