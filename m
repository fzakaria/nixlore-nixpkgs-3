From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsend: 0.2.61 -> 0.2.64
Date: Mon, 18 May 2020 17:40:55 +0000
Message-ID: <88063.c630335111@nixpkgs.nixlore.dev>
In-Reply-To: <88063@nixpkgs.nixlore.dev>
References: <88063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88063#issuecomment-630335111
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssl is no longer required on macOS and Windows, but is still required on Linux and FreeBSD (apparently this is because of an indirect dependency that's pulling it in). We should probably update the Nix dependencies accordingly.
