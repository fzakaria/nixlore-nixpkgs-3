From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup hooks are polluting NIX_LDFLAGS
Date: Sun, 06 May 2018 23:03:47 +0000
Message-ID: <40046.c386923635@nixpkgs.nixlore.dev>
In-Reply-To: <40046@nixpkgs.nixlore.dev>
References: <40046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40046#issuecomment-386923635
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a paragraph in the docs that I personally read as: While hooks are convenient, they are difficult to do right. There are however no suggestions on how to achieve idempotency in hooks. https://github.com/NixOS/nixpkgs/blob/eca5c99bf8a115ffd9513f91decc064a5bb3ff6d/doc/stdenv.xml#L1965-L1978
