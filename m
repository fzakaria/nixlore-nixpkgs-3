From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow 1.9.0: libforestprotos.so: cannot open shared object file
Date: Fri, 21 Sep 2018 05:26:00 +0000
Message-ID: <46841.c423417201@nixpkgs.nixlore.dev>
In-Reply-To: <46841@nixpkgs.nixlore.dev>
References: <46841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46841#issuecomment-423417201
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baracoder Can you find out if this library is normally distributed with tensorflow or not?
When you know where it is, the RPATH needs to be adjusted in the tensorflow/binary.nix derivation.
