From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mupen64plus fails to build on 16.03
Date: Sun, 10 Apr 2016 14:47:23 +0000
Message-ID: <14569.c207995274@nixpkgs.nixlore.dev>
In-Reply-To: <14569@nixpkgs.nixlore.dev>
References: <14569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14569#issuecomment-207995274
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `NIX_CFLAGS_COMPILE = "-fgnu89-inline";` could help as well.
