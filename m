From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 14 Jul 2018 15:10:54 +0000
Message-ID: <42807.c405029397@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-405029397
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce the onnx problem locally. The error reported by @GrahamcOfBorg  is
`/build/onnx-1.2.2/tools/protoc-gen-mypy.py: program not found or is not executable`
The thing is we don't have mypy for python2 so I removed it from the buildInpnuts. On my machine that worked.
