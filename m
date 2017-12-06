From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmTools: support specifying multiple repositories
Date: Wed, 06 Dec 2017 19:59:14 +0000
Message-ID: <32320.c349757014@nixpkgs.nixlore.dev>
In-Reply-To: <32320@nixpkgs.nixlore.dev>
References: <32320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32320#issuecomment-349757014
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latter option prevents building during evaluation.

How RPM deals with dependencies isn't trivial though. Packages don't necessarily directly depend on other packages, but instead they specify which files they require and which files they provide. Based on that one can find multiple packages that fulfill requirements.
