From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Thu, 03 Sep 2015 12:58:30 +0000
Message-ID: <9044.c137431423@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-137431423
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin bootstrap uses the system find. `busybox find` doesn't support `-executable` either.
