From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: remove scp support via libssh2
Date: Mon, 28 Dec 2026 17:12:57 +0000
Message-ID: <608572.c8158115947@nixpkgs.nixlore.dev>
In-Reply-To: <608572@nixpkgs.nixlore.dev>
References: <608572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608572#issuecomment-8158115947
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes sense to keep libssh2 support for `pkgs.curlFull`, and just remove it from `pkgs.curl`
