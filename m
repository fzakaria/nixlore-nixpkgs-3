From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add package.el-based emacs package builder
Date: Thu, 12 Feb 2015 16:42:38 +0000
Message-ID: <6250.c74104606@nixpkgs.nixlore.dev>
In-Reply-To: <6250@nixpkgs.nixlore.dev>
References: <6250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6250#issuecomment-74104606
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij as I understand it (the overall builder structure was stolen from @peti's excellent cabal builder), the `self` business does some fancy knot-tying to allow the default attributes and the custom attributes to reference each other. Whether this is required is a good question.. I notice that the new haskellng builder does _not_ do this anymore. I'll experiment a bit this weekend (and will add some `meta` info!)
