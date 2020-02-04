From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.mailman has unresolved dependency on urllib3
Date: Tue, 04 Feb 2020 15:21:37 +0000
Message-ID: <79222.c581960371@nixpkgs.nixlore.dev>
In-Reply-To: <79222@nixpkgs.nixlore.dev>
References: <79222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79222#issuecomment-581960371
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WTF? I already reverted the commit that caused the problem: https://github.com/NixOS/nixpkgs/commit/76af9e8438cce6c503255be09f73d3b54699a254
