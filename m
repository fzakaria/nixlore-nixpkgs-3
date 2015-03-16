From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url fails to fetch local file (1.5G)
Date: Mon, 16 Mar 2015 16:06:52 +0000
Message-ID: <6828.c81764285@nixpkgs.nixlore.dev>
In-Reply-To: <6828@nixpkgs.nixlore.dev>
References: <6828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6828#issuecomment-81764285
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clearly, curl failing is not a good error message if the file doesn't fit into `/tmp`. Ideally we could handle `file://` as a special case.
