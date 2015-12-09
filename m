From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: add service
Date: Wed, 09 Dec 2015 14:45:42 +0000
Message-ID: <11565.c163268252@nixpkgs.nixlore.dev>
In-Reply-To: <11565@nixpkgs.nixlore.dev>
References: <11565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11565#issuecomment-163268252
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm I think so, the socket is owned by root for authentication. Although we could add a `rkt` group similar to Docker.
