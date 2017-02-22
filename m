From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 22 Feb 2017 00:30:34 +0000
Message-ID: <22764.c281528445@nixpkgs.nixlore.dev>
In-Reply-To: <22764@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#issuecomment-281528445
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 , also can you add tests cases for checking that `disabledModules` allow some to declare an option which would otherwise conflict, and to check that we can remove a definition as well.  There is a test directory under `lib` which already contains module test that you can follow.
