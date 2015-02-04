From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.gcc fails to build on OS X
Date: Wed, 04 Feb 2015 17:50:33 +0000
Message-ID: <6148.c72902942@nixpkgs.nixlore.dev>
In-Reply-To: <6148@nixpkgs.nixlore.dev>
References: <6148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6148#issuecomment-72902942
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell '<nixpkgs>' -A gcc` is what I thought would work, but it tries to compile `gcc` first, fails, and then drops me back in my normal shell.
