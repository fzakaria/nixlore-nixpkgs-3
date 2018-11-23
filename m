From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impure GNU specific sed usage
Date: Fri, 23 Nov 2018 14:09:45 +0000
Message-ID: <50952.c441250163@nixpkgs.nixlore.dev>
In-Reply-To: <50952@nixpkgs.nixlore.dev>
References: <50952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50952#issuecomment-441250163
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We depend on a lot bash-features in our stdenv infrastructure, that are non-posix.
It makes our code more robust, faster and maintainable I don't think we should drop that. I don't see how POSIX would provide us significant benefit in this area given that those tools are more portable then nix itself.
