From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quodlibet-full fails to install on nixos-unstable
Date: Sun, 03 Feb 2019 13:49:14 +0000
Message-ID: <53938.c460053170@nixpkgs.nixlore.dev>
In-Reply-To: <53938@nixpkgs.nixlore.dev>
References: <53938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53938#issuecomment-460053170
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we should probably add `doCheck = false` in the expression if this still occurs.
