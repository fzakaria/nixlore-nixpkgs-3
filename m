From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unison fails t build, citing 'Unbound value Gpointer.region_of_string' (nixOs 19.03)
Date: Sun, 22 Sep 2019 06:09:06 +0000
Message-ID: <61867.c533853112@nixpkgs.nixlore.dev>
In-Reply-To: <61867@nixpkgs.nixlore.dev>
References: <61867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61867#issuecomment-533853112
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on linux for me as well. But unfortunately fails on osx with the same error message. 
My guess is both version are being compiled with different versions of the ocaml compiler (linux: ocaml-4.0.5, osx: ocaml-4.0.6). What's the best way to align this?
