From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gnome and Pantheon: install nixos wallpapers
Date: Wed, 29 Apr 2020 00:33:50 +0000
Message-ID: <86163.c620924872@nixpkgs.nixlore.dev>
In-Reply-To: <86163@nixpkgs.nixlore.dev>
References: <86163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86163#issuecomment-620924872
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would using `builtins.toString` on the path remove the context and fix the error?
