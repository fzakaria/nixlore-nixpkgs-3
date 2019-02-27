From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: avoid xorg build dependency
Date: Wed, 27 Feb 2019 07:27:45 +0000
Message-ID: <56066.c467753878@nixpkgs.nixlore.dev>
In-Reply-To: <56066@nixpkgs.nixlore.dev>
References: <56066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56066#issuecomment-467753878
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `xorgproto.meta.broken=true` on my Mac because it helps me detect packages that probably need a `x11Support` flag. `lndir` includes a bunch of `xorgproto` headers (go figure why). 

Would it be better to have `lndir` be one of the forks that doesn't require `xorgproto` headers to build?
