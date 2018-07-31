From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strelka: init 2.9.5
Date: Tue, 31 Jul 2018 09:13:37 +0000
Message-ID: <44250.c409152609@nixpkgs.nixlore.dev>
In-Reply-To: <44250@nixpkgs.nixlore.dev>
References: <44250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44250#issuecomment-409152609
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be preferable to package the dependncies in `redist` and use them instead of awkwardly patching them in `postFixup`.
