From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_basho_R16B03: adding to main repository
Date: Mon, 14 Nov 2016 12:11:35 +0000
Message-ID: <20131.c260319851@nixpkgs.nixlore.dev>
In-Reply-To: <20131@nixpkgs.nixlore.dev>
References: <20131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20131#issuecomment-260319851
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not coming back to this earlier. The build still fails with `make[3]: ../bin/diameterc: Command not found` for me.

Could you try enabling `nix.useSandbox` (even temporarily) and build this package with it? This should produce the same error as on my machine.
