From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils needs patching for `bdist_rpm` to work
Date: Tue, 14 Apr 2020 09:21:54 +0000
Message-ID: <85204.c613327460@nixpkgs.nixlore.dev>
In-Reply-To: <85204@nixpkgs.nixlore.dev>
References: <85204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85204#issuecomment-613327460
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it's trivial to just remove the prefix so it would search `$PATH` so you could make it work when having `rpm` available`.
