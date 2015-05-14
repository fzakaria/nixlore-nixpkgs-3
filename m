From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update zdoom package
Date: Thu, 14 May 2015 15:10:41 +0000
Message-ID: <7797.c102066999@nixpkgs.nixlore.dev>
In-Reply-To: <7797@nixpkgs.nixlore.dev>
References: <7797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7797#issuecomment-102066999
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `NIX_CFLAGS_COMPILE = [ "${SDL2}/include/SDL2" ];`
