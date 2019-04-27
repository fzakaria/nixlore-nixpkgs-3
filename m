From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pazi: init
Date: Sat, 27 Apr 2019 14:58:02 +0000
Message-ID: <60324.c487292809@nixpkgs.nixlore.dev>
In-Reply-To: <60324@nixpkgs.nixlore.dev>
References: <60324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60324#issuecomment-487292809
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to see thing slike `install -D misc/__khal $out/share/zsh/site-functions/__khal`(as in the khal program). Calling the binary to generate the script as is done here is slower (?)! maybe you can save the completion in the package or upstream this. Or drop everything if this is too much work :)
