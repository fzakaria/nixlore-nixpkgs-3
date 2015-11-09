From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update fsharp to 4.0.0.4
Date: Mon, 09 Nov 2015 18:20:09 +0000
Message-ID: <10900.c155145678@nixpkgs.nixlore.dev>
In-Reply-To: <10900@nixpkgs.nixlore.dev>
References: <10900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10900#issuecomment-155145678
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` will rebuild all packages that depend on your modifications, which includes but is not limited to the package you’ve modified.

In particular, the package `dotnetPackages.MonoDevelopFSharpBinding` which depends on `fsharp` is rebuilt and it fails. Maybe it should be updated as well. cc maintainer @obadz
