From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aescrypt: fix darwin build
Date: Sat, 26 May 2018 20:54:41 +0000
Message-ID: <41111.c392287551@nixpkgs.nixlore.dev>
In-Reply-To: <41111@nixpkgs.nixlore.dev>
References: <41111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41111#issuecomment-392287551
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `makeFlags` and the patch both solve the same problem just in different ways. One of them should be enough.
