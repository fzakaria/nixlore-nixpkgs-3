From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document why there is no JRE or a jre_headless for java derivations after 8
Date: Wed, 17 Jun 2020 22:24:21 +0000
Message-ID: <79490.c645657787@nixpkgs.nixlore.dev>
In-Reply-To: <79490@nixpkgs.nixlore.dev>
References: <79490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79490#issuecomment-645657787
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a make target `legacy-jre-image` which is also used to generate AdoptOpenJDKs jre variants.
