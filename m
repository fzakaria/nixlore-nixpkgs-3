From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drop LD_LIBRARY_PATH for opengl programs
Date: Mon, 20 May 2019 16:06:58 +0000
Message-ID: <11434.c494051278@nixpkgs.nixlore.dev>
In-Reply-To: <11434@nixpkgs.nixlore.dev>
References: <11434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11434#issuecomment-494051278
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's https://github.com/NixOS/nixpkgs/pull/60985, which will set RUNPATH in various dispatch libraries to look in `/run/opengl-driver(-32)`, and I suggested dropping the global `LD_LIRARY_PATH` there, too.
