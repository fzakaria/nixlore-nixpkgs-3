From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils needs patching for `bdist_rpm` to work
Date: Tue, 14 Apr 2020 12:00:05 +0000
Message-ID: <85204.c613400738@nixpkgs.nixlore.dev>
In-Reply-To: <85204@nixpkgs.nixlore.dev>
References: <85204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85204#issuecomment-613400738
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off-topic: Whatever is wrong with that is currently also affecting py39 when "hasDistutilsCxxPatch" is false: https://github.com/NixOS/nixpkgs/blob/e50c67ad7eefa8e77436fbd0366b69638b1c8713/pkgs/development/interpreters/python/cpython/default.nix#L119-L124
Which also fails to evaluate.
