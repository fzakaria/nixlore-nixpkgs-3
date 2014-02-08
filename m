From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Define a standard way/location for non-standard(eg. html) package documentation
Date: Sat, 08 Feb 2014 19:22:00 +0000
Message-ID: <1684.c34553099@nixpkgs.nixlore.dev>
In-Reply-To: <1684@nixpkgs.nixlore.dev>
References: <1684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1684#issuecomment-34553099
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentoo installs it inside `/usr/share/doc/${PF}/html`, so we could put it inside `$out/share/doc/${name}/html` to avoid conflicts in profile
