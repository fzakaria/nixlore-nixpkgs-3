From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epsxe cannot find libGL.so.1 on startup
Date: Mon, 10 Dec 2018 20:54:30 +0000
Message-ID: <51845.c445969004@nixpkgs.nixlore.dev>
In-Reply-To: <51845@nixpkgs.nixlore.dev>
References: <51845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51845#issuecomment-445969004
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems adding `libGLU_combined` to the `buildInputs` fixes this problem.
