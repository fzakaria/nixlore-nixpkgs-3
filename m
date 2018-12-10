From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `buildOcaml` in `nix-shell` results in error about mkdir
Date: Mon, 10 Dec 2018 20:11:21 +0000
Message-ID: <51658.c445955547@nixpkgs.nixlore.dev>
In-Reply-To: <51658@nixpkgs.nixlore.dev>
References: <51658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51658#issuecomment-445955547
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity: why did you try to use `buildOcaml`?

I guess you can explicitly set `createFindlibDestdir` to `false`.
