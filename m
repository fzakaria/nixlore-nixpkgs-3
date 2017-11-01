From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] i686 support
Date: Wed, 01 Nov 2017 14:08:17 +0000
Message-ID: <31089.c341116233@nixpkgs.nixlore.dev>
In-Reply-To: <31089@nixpkgs.nixlore.dev>
References: <31089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31089#issuecomment-341116233
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We actually build the stdenv + all tests (https://hydra.nixos.org/eval/1406535?filter=i686-linux&compare=1406474&full=#tabs-still-succeed) which should make quite a few packages available in the binary cache.
