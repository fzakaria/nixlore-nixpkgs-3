From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Loxodo to python-packages.nix
Date: Sun, 25 Jan 2015 02:27:12 +0000
Message-ID: <5946.c71347416@nixpkgs.nixlore.dev>
In-Reply-To: <5946@nixpkgs.nixlore.dev>
References: <5946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5946#issuecomment-71347416
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the build failed, but somehow I doubt this python package is responsible.

Travis mentions something about "g++: internal compiler error: Killed (program cc1plus)" when compiling LLVM.

Let me know if there's anything I can do to further verify my change or clear up the error.
