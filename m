From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix CUDA build
Date: Sun, 27 Dec 2026 23:29:44 +0000
Message-ID: <608174.c8133213890@nixpkgs.nixlore.dev>
In-Reply-To: <608174@nixpkgs.nixlore.dev>
References: <608174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608174#issuecomment-8133213890
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227232944.Kfku-xdDLNLe2HiZF6FKayZXib3gsLCqshnoOK2vUL8@z>

In addition to needing `nvtx`, I am getting:

> /nix/store/9vvp8fjajfjvsr57v3d3prhcpj53242y-stdenv-linux/setup: line 263: remove-references-to: command not found
