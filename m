From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fractal panics at runtime
Date: Mon, 05 Aug 2019 18:39:02 +0000
Message-ID: <65843.c518350147@nixpkgs.nixlore.dev>
In-Reply-To: <65843@nixpkgs.nixlore.dev>
References: <65843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65843#issuecomment-518350147
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/NixOS/nixpkgs/issues/65843#issuecomment-517929514 the code that causes the panic is gone,
 but until https://github.com/NixOS/nixpkgs/pull/65850 hits master there will be issues with memory unsafety
as there's no pre-condition checks and assertions.

But yes, this issue is fixed. Thanks for responding @colemickens.
