From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Valgrind's memcheck reporting many false positives
Date: Fri, 19 May 2017 15:22:19 +0000
Message-ID: <25917.c302732632@nixpkgs.nixlore.dev>
In-Reply-To: <25917@nixpkgs.nixlore.dev>
References: <25917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25917#issuecomment-302732632
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the build-time closure size actually the problem though, as opposed to the mass-rebuild chains? Because so much depends on libdrm, and that would mean that every change to valgrind would also mean a rebuild of libdrm...
