From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceDependency should be recursive
Date: Thu, 03 Mar 2016 17:59:51 +0000
Message-ID: <13648.c191887965@nixpkgs.nixlore.dev>
In-Reply-To: <13648@nixpkgs.nixlore.dev>
References: <13648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13648#issuecomment-191887965
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If vulnerability is in openssl, and it's reverse dependencies are replaced, is Package B that depends on A that depends on openssl also replaced?
