From: "CarlosMChica" <CarlosMChica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount: fix build
Date: Tue, 30 Oct 2018 19:51:21 +0000
Message-ID: <49484.c434444846@nixpkgs.nixlore.dev>
In-Reply-To: <49484@nixpkgs.nixlore.dev>
References: <49484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49484#issuecomment-434444846
X-GitHub-Login: CarlosMChica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried `nix-shell -p beancount` after moving `pytest` from `propagatedBuildInputs` to `checkInputs` but it failed.
