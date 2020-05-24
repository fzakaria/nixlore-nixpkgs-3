From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _3mux: 0.2.0 -> 1.0.1
Date: Sun, 24 May 2020 12:08:14 +0000
Message-ID: <86309.c633221489@nixpkgs.nixlore.dev>
In-Reply-To: <86309@nixpkgs.nixlore.dev>
References: <86309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86309#issuecomment-633221489
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 I read through #88258, but I have a question about `vendorSha256`: is the actual SHA-256 _exactly the same_ as `modSha256` (e.g. it's only a rename), or is it generated differently?

It is generated differently hence the rename.
