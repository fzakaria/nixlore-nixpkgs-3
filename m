From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby depends on gcc at runtime (through groff)
Date: Mon, 31 Oct 2016 19:12:02 +0000
Message-ID: <20027.c257390698@nixpkgs.nixlore.dev>
In-Reply-To: <20027@nixpkgs.nixlore.dev>
References: <20027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20027#issuecomment-257390698
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh actually, the `gcc` dependency is just `lib`, so not a big deal. The closure is still annoyingly large, but I'll look into it later.
