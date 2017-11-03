From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 07:07:06 +0000
Message-ID: <31150.c341633984@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-341633984
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier You mean `generate-nix-pkg`? I do have it installed. I even think I know how to use it (hence the issues opened on nest).

Oh. So you're saying that I have to run `generate-nix-pkg` to generate the file that will use `mkRustCrate`? I see. Will try that then.


BTW. `generate-nix-pkg` worked for this project, but generated a line `src = ./` that is an error. I had to manually fix it to be `src = ./.`. No idea why.

Back to trying it out. Will report on results. Thanks!
