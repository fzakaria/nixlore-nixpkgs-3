From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen: polarssl extfile vulnerable to CVE-2015-1182
Date: Wed, 09 Mar 2016 18:57:54 +0000
Message-ID: <6568.c194451751@nixpkgs.nixlore.dev>
In-Reply-To: <6568@nixpkgs.nixlore.dev>
References: <6568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6568#issuecomment-194451751
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed stubdom build in xen as it was breaking the compilation and also removed now unneeded dependencies (including polarssl). See https://github.com/NixOS/nixpkgs/commit/9ad60eae48c86ea2b8aa8901e87d6ba90f399400 and commit 9c36de8cb2260d1992b41555059bccd105cbd09e
