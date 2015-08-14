From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A mechanism to run containers on different "channels" from their hosts
Date: Fri, 14 Aug 2015 15:06:05 +0000
Message-ID: <7467.c131140121@nixpkgs.nixlore.dev>
In-Reply-To: <7467@nixpkgs.nixlore.dev>
References: <7467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7467#issuecomment-131140121
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new [`fetchTarball` builtin](https://github.com/NixOS/nix/commit/000b5a000f8ceef9d79c7e8a9835fde9a98c367f) could make this quite pleasant, if the container mechanism just let us specify what we wanted to evaluate the config with.

@edolstra @nbp any ideas?
