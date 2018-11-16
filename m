From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnist: init at 2018-11-16
Date: Fri, 16 Nov 2018 09:05:28 +0000
Message-ID: <50448.c439327720@nixpkgs.nixlore.dev>
In-Reply-To: <50448@nixpkgs.nixlore.dev>
References: <50448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50448#issuecomment-439327720
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also wondering if this is the right way of doing multi-source derivations. I've just copied the style from Ocaml derivations. I also wonder about `mv` vs `cp` operations in the install phase. The files are not meant to be unpacked, as MNIST readers expect the data as compressed.
