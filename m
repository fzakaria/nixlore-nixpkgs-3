From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error deriving texlive with bussproofs following documentation
Date: Wed, 07 Mar 2018 19:30:22 +0000
Message-ID: <36443.c371256154@nixpkgs.nixlore.dev>
In-Reply-To: <36443@nixpkgs.nixlore.dev>
References: <36443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36443#issuecomment-371256154
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to add `scheme-small` to the list, or something. The wrapper assumes that the combination is useful, for example, contains `tex` executable…
