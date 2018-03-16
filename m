From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ocaml Janestreet Packages: fix installation path of stub dlls.
Date: Fri, 16 Mar 2018 08:04:06 +0000
Message-ID: <34931.c373634567@nixpkgs.nixlore.dev>
In-Reply-To: <34931@nixpkgs.nixlore.dev>
References: <34931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34931#issuecomment-373634567
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally understood that the hook that I proposed in #34981 does not belong to `utop` but rather to `findlib`. See #37161.
