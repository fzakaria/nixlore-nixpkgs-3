From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arpack derivation partially broken
Date: Mon, 22 Jan 2018 23:43:34 +0000
Message-ID: <33921.c359612945@nixpkgs.nixlore.dev>
In-Reply-To: <33921@nixpkgs.nixlore.dev>
References: <33921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33921#issuecomment-359612945
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting INTERFACE64=1 for arpack configure resolves the problem.
