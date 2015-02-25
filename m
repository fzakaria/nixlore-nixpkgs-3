From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPkgs tries to rm on read-only filesystem
Date: Wed, 25 Feb 2015 19:28:57 +0000
Message-ID: <6063.c76036601@nixpkgs.nixlore.dev>
In-Reply-To: <6063@nixpkgs.nixlore.dev>
References: <6063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6063#issuecomment-76036601
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in `haskellngPackages.ghcWithPackages`.
