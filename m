From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] environment.shellAliases: change default behavior
Date: Fri, 12 Oct 2018 13:49:52 +0000
Message-ID: <44441.c429332129@nixpkgs.nixlore.dev>
In-Reply-To: <44441@nixpkgs.nixlore.dev>
References: <44441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44441#issuecomment-429332129
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, usually that's done by allowing `null` values (prepending the type with `nullOr`) and handling that as non-presence when generating. Feel free to add support for that as well.
