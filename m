From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: 1.4.1 -> 2.0.3
Date: Sat, 18 Apr 2020 18:02:25 +0000
Message-ID: <85501.c615914561@nixpkgs.nixlore.dev>
In-Reply-To: <85501@nixpkgs.nixlore.dev>
References: <85501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85501#issuecomment-615914561
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

micro has some Go dependencies starting from 2.0.0. It seems to be using Go modules, so I can use either buildGoModule or buildGoPackage. Is one of them preferred?
