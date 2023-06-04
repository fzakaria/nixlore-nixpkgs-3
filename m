From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundle an expression that produces the smallest viable NixOS image
Date: Sun, 04 Jun 2023 17:32:39 +0000
Message-ID: <21315.c1575649751@nixpkgs.nixlore.dev>
In-Reply-To: <21315@nixpkgs.nixlore.dev>
References: <21315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21315#issuecomment-1575649751
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python dependencies, in my personal experience, are rather large. It might be wise not to ship too much Python code in minimal images, if possible.
