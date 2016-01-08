From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg: no space left on devace
Date: Fri, 08 Jan 2016 17:37:09 +0000
Message-ID: <12240.c170068178@nixpkgs.nixlore.dev>
In-Reply-To: <12240@nixpkgs.nixlore.dev>
References: <12240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12240#issuecomment-170068178
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you can not solve that warning (except by reducing the size of the directory that's copied into the store when you enter `nix-shell`).
