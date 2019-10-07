From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: Propagate build inputs, add $LDFLAGS
Date: Mon, 07 Oct 2019 01:13:43 +0000
Message-ID: <70466.c538808865@nixpkgs.nixlore.dev>
In-Reply-To: <70466@nixpkgs.nixlore.dev>
References: <70466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70466#issuecomment-538808865
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate, `-compress` does not work without upx and binutils.
On it's own, vlang will not compile programs that require glfw, freetype, or openssl without the fhs env.
I'll test your command real quick.
