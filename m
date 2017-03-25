From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asciidoctor-pdf not accessible
Date: Sat, 25 Mar 2017 16:21:00 +0000
Message-ID: <24293.c289222040@nixpkgs.nixlore.dev>
In-Reply-To: <24293@nixpkgs.nixlore.dev>
References: <24293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24293#issuecomment-289222040
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm but `asciidoctor-pdf` does not make it into `$out` only in `${ruby.gemPath}/bin` so it is not really accessible.
