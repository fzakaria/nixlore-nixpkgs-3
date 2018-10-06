From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: fix on darwin
Date: Sat, 06 Oct 2018 18:56:16 +0000
Message-ID: <47939.c427598086@nixpkgs.nixlore.dev>
In-Reply-To: <47939@nixpkgs.nixlore.dev>
References: <47939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47939#issuecomment-427598086
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I think the only thing that the emscripten/javascript build of jsonnet gets used for is its own documentation, and we might be better off not building by default.
