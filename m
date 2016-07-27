From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacspeak add at 44
Date: Wed, 27 Jul 2016 14:13:05 +0000
Message-ID: <17022.c235597675@nixpkgs.nixlore.dev>
In-Reply-To: <17022@nixpkgs.nixlore.dev>
References: <17022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17022#issuecomment-235597675
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KoviRobi You need to set `EMACSLOADPATH` for the script so it Emacs can find your package.
