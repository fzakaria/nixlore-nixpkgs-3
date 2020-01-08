From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc-1.17.0 fails to build
Date: Wed, 08 Jan 2020 06:26:07 +0000
Message-ID: <76973.c571909455@nixpkgs.nixlore.dev>
In-Reply-To: <76973@nixpkgs.nixlore.dev>
References: <76973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76973#issuecomment-571909455
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes but I still need to get the full path to it for -J and there is no default directory so you could omit the -J if you mean that.
See point 3 in https://dlang.org/spec/expression.html#ImportExpression .
