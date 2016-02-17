From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fs: fix to make it work on Python3
Date: Wed, 17 Feb 2016 18:10:22 +0000
Message-ID: <13066.c185329510@nixpkgs.nixlore.dev>
In-Reply-To: <13066@nixpkgs.nixlore.dev>
References: <13066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13066#issuecomment-185329510
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably picking up tests in source code instead of $out (another reason to do two step generation of code)
