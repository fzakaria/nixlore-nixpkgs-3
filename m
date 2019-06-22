From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yj: init at 4.0.0
Date: Sat, 22 Jun 2019 11:24:31 +0000
Message-ID: <63621.c504657193@nixpkgs.nixlore.dev>
In-Reply-To: <63621@nixpkgs.nixlore.dev>
References: <63621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63621#issuecomment-504657193
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you use [`buildGoModule`](https://nixos.org/nixpkgs/manual/#ssec-go-modules)?

I’d rather not, because it uses fixed output derivations.
