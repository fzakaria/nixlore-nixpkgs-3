From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack is broken on Nixos
Date: Mon, 15 Jul 2019 16:24:00 +0000
Message-ID: <64746.c511471448@nixpkgs.nixlore.dev>
In-Reply-To: <64746@nixpkgs.nixlore.dev>
References: <64746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64746#issuecomment-511471448
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsStatic seems pretty broken: I have just tried building a go executable and it came out dynamically linked against glibc. Perhaps there should be an issue (or project maybe) tracking this problems.
