From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonPackages.pwntools` needs cross-compiled version of `binutils`
Date: Mon, 18 May 2020 13:51:25 +0000
Message-ID: <87978.c630196759@nixpkgs.nixlore.dev>
In-Reply-To: <87978@nixpkgs.nixlore.dev>
References: <87978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87978#issuecomment-630196759
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would that be a solution though?

I mean, I would expect the Python package to be compiled to target the host nonetheless, but with some cross-compiled dependencies (for several architectures - say you want to write shellcode to target `arm` then `aarch64`, you don't want to reinstall `pwntools`).

Or maybe I am misunderstanding what you mean by "cross-compiled Python packages"...
