From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Wed, 28 Oct 2026 23:37:50 +0000
Message-ID: <563493.c6483571464@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#issuecomment-6483571464
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028233750.8EDXT732nscMdkXEBZCDgmzLm5YMgz-rUbkMAwFIzwg@z>

If `fastmcp` depends on `fastmcp-slim` and `fastmcp-slim` depends on `fastmcp` (for `src` and `version`), how do you cut that knot?
