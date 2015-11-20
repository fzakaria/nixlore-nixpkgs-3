From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage uses postFixup for itself
Date: Fri, 20 Nov 2015 12:59:51 +0000
Message-ID: <9204.c158392832@nixpkgs.nixlore.dev>
In-Reply-To: <9204@nixpkgs.nixlore.dev>
References: <9204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9204#issuecomment-158392832
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, we can't use `fixup` phase itself since it proves to be useful. We should probably define our own phase where wrappers are generated.
