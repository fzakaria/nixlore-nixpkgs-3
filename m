From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sstp client.
Date: Fri, 30 Jan 2015 09:58:22 +0000
Message-ID: <6064.c72178339@nixpkgs.nixlore.dev>
In-Reply-To: <6064@nixpkgs.nixlore.dev>
References: <6064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6064#issuecomment-72178339
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No in fact you should be adding `--with-pppd-plugin-dir=$out/lib/pppd` to the configureFlags. Try `$(out)`.
