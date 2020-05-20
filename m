From: "gares" <gares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.elpi: 1.10.2 -> 1.11.0
Date: Wed, 20 May 2020 15:10:43 +0000
Message-ID: <87711.c631536856@nixpkgs.nixlore.dev>
In-Reply-To: <87711@nixpkgs.nixlore.dev>
References: <87711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87711#issuecomment-631536856
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hum, then you can probably call dune and only keep the `elpi` binary (no other binary in $out/bin)
