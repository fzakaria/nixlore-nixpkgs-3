From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: apply wrapper to all packages in python.buildEnv extraLibs
Date: Mon, 30 Nov 2015 09:54:05 +0000
Message-ID: <11147.c160580284@nixpkgs.nixlore.dev>
In-Reply-To: <11147@nixpkgs.nixlore.dev>
References: <11147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11147#issuecomment-160580284
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I've updated the wrapper. By moving paths into a let expression and then inheriting it again I was able to make it a non-recursive set.
