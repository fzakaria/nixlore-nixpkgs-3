From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] croc: init at 6.1.1
Date: Wed, 31 Jul 2019 09:52:58 +0000
Message-ID: <65622.c516781183@nixpkgs.nixlore.dev>
In-Reply-To: <65622@nixpkgs.nixlore.dev>
References: <65622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65622#issuecomment-516781183
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I don't think I explained https://github.com/NixOS/nixpkgs/pull/65622#discussion_r309097930 properly.

`buildGoModule` sets platforms automatically to `go.meta.platforms`. So in most cases it's unneeded.
