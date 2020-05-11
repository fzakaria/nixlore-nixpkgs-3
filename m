From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AgdaStdlib fails to build on darwin
Date: Mon, 11 May 2020 20:27:15 +0000
Message-ID: <87608.c626942052@nixpkgs.nixlore.dev>
In-Reply-To: <87608@nixpkgs.nixlore.dev>
References: <87608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87608#issuecomment-626942052
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, the new infrastructure in #76653 is looking promising! Using `agda.withPackages` on that branch solved it for me: https://github.com/mcwitt/plfa.github.io/blob/8ea3b50ddc2ab2355f19152bfbd683747296d1a2/shell.nix
