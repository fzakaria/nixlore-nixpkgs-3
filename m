From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: fix build for Darwin
Date: Thu, 08 Dec 2016 20:50:39 +0000
Message-ID: <20940.r12114527@nixpkgs.nixlore.dev>
In-Reply-To: <20940@nixpkgs.nixlore.dev>
References: <20940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20940#pullrequestreview-12114527
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Have you tried rewriting the paths with `install_name_tool -change $lib $out/lib` instead? It's not necessary but I usually prefer it if it's not to much work.

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
