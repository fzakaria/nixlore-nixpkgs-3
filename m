From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use makeLibraryPath, so we don't use the dev outputs
Date: Mon, 02 May 2016 00:13:38 +0000
Message-ID: <15124.c216083411@nixpkgs.nixlore.dev>
In-Reply-To: <15124@nixpkgs.nixlore.dev>
References: <15124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15124#issuecomment-216083411
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Readded libX11 just in case old Minecraft releases rely on it (since the version selector in the launcher allows you to play older releases)
