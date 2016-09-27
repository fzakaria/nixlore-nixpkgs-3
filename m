From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: fix dynamic hash lookup
Date: Tue, 27 Sep 2016 22:19:29 +0000
Message-ID: <18915.c250016125@nixpkgs.nixlore.dev>
In-Reply-To: <18915@nixpkgs.nixlore.dev>
References: <18915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18915#issuecomment-250016125
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @Mic92 see https://nixos.org/nix/manual/#sec-language-operators, `cfg . attribute or null` is something different in behaviour then `cfg.attribute`. The later breaks when the attribute is not there, the former returns the given default.
