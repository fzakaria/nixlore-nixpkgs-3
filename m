From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsclient does not work in Nix shells due to changed TMPDIR
Date: Fri, 10 Jun 2022 18:22:35 +0000
Message-ID: <55201.c1152623113@nixpkgs.nixlore.dev>
In-Reply-To: <55201@nixpkgs.nixlore.dev>
References: <55201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55201#issuecomment-1152623113
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the issue is solved for nix-direnv, but did you ever find a workaround for nix-shell (and by extension `nix develop`) @Blaisorblade ?
