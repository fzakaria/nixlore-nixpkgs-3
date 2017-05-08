From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: compiling with ghcjsHEAD produces huge amount of files.
Date: Mon, 08 May 2017 18:49:22 +0000
Message-ID: <25595.c299956495@nixpkgs.nixlore.dev>
In-Reply-To: <25595@nixpkgs.nixlore.dev>
References: <25595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25595#issuecomment-299956495
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But more seriously, it seems like intuitively there should be more symlinking going on to avoid this proliferation of files. Is the `ghcjs-*-with-packages` not symlinking?
