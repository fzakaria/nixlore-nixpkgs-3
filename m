From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] updated box2d from 2.1.2 to 3.1.0
Date: Wed, 23 Jul 2014 14:04:49 +0000
Message-ID: <3351.c49877811@nixpkgs.nixlore.dev>
In-Reply-To: <3351@nixpkgs.nixlore.dev>
References: <3351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3351#issuecomment-49877811
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you've been "scooped", as the term goes, since https://github.com/NixOS/nixpkgs/commit/be4bdff8ab1358694a048475b4a95074e9eae6d6 already updated to 2.3.0 (which is what your commit does; AFAICT there is no 3.1.0). 

If you're feeling up to it, you might try instead to package [2.3.2](https://code.google.com/p/box2d/source/detail?r=313), which requires updating the CMakelists.txt (unmaintained by Catto) to match the Visual Studio project (apparently maintained by Catto).
