From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cntk: mark as broken with python 3.7
Date: Mon, 08 Apr 2019 14:37:32 +0000
Message-ID: <59178.c480859133@nixpkgs.nixlore.dev>
In-Reply-To: <59178@nixpkgs.nixlore.dev>
References: <59178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59178#issuecomment-480859133
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails with
> unable to execute 'mpic++': No such file or directory

because openmpi isn't in `nativeBuildInputs`. However, I'm not sure if that one should remain in `buildInputs` too.
