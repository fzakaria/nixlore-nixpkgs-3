From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some user-set aliases get ignored
Date: Thu, 05 Oct 2017 17:38:33 +0000
Message-ID: <24560.c334538169@nixpkgs.nixlore.dev>
In-Reply-To: <24560@nixpkgs.nixlore.dev>
References: <24560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24560#issuecomment-334538169
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/ddb6d0962e56c8da567e89ca0e132154507616af/nixos/modules/config/shells-environment.nix#L117
i think the issue, is that the `types.attrs` type doesnt clearly define the merge policy when there are conflicting keys
https://github.com/NixOS/nixpkgs/blob/master/lib/types.nix#L147-L152
