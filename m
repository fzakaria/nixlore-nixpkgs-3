From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python switch from gcc to cc cause distutils to fail compilation of C code
Date: Thu, 15 Jan 2015 13:36:27 +0000
Message-ID: <5655.c70086009@nixpkgs.nixlore.dev>
In-Reply-To: <5655@nixpkgs.nixlore.dev>
References: <5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5655#issuecomment-70086009
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, instead of using an hardcoded gcc or cc, simply use a variable somewhere in nix or an env variable.
