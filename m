From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange aws-sdk-cpp rpath-fu leads to huge Nix closures
Date: Mon, 17 Jul 2017 14:15:55 +0000
Message-ID: <27348.c315768621@nixpkgs.nixlore.dev>
In-Reply-To: <27348@nixpkgs.nixlore.dev>
References: <27348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27348#issuecomment-315768621
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I guess the `lib` output of `gcc` is a lot smaller than `clang`, which might not even have split outputs right now. I still don't know why the manual rpath-ing is necessary though?
