From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslscan: enabling scanning for sslv3
Date: Mon, 13 Apr 2020 22:36:39 +0000
Message-ID: <85177.r392485823@nixpkgs.nixlore.dev>
In-Reply-To: <85177@nixpkgs.nixlore.dev>
References: <85177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85177#pullrequestreview-392485823
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It builds and works with `NIXPKGS_ALLOW_INSECURE=1`. Unfortunately, I have no idea how to test whether SSL3 support works, I couldn't find an SSL3 test server (somehow it's not provided by badssl.com?).

Reviewed-by: sugar700 <sugar700@users.noreply.github.com>
