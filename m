From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Fri, 12 Aug 2016 08:44:03 +0000
Message-ID: <17670.c239393065@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#issuecomment-239393065
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's generally a good idea to keep the sandbox enabled during builds. If your package doesn't build with sandboxing enabled, it usually has some kind of impurity.
