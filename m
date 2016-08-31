From: "SN4T14" <SN4T14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages potentially breaking version parsing
Date: Wed, 31 Aug 2016 17:57:24 +0000
Message-ID: <18162.c243847149@nixpkgs.nixlore.dev>
In-Reply-To: <18162@nixpkgs.nixlore.dev>
References: <18162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18162#issuecomment-243847149
X-GitHub-Login: SN4T14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, it'll be fine until a package switches to a non-git version, and now suddenly the package is parsed as "velox" instead of "velox-git".
