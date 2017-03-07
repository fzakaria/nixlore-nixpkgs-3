From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cal --color doesn't show any colours
Date: Tue, 07 Mar 2017 06:07:20 +0000
Message-ID: <15616.c284631024@nixpkgs.nixlore.dev>
In-Reply-To: <15616@nixpkgs.nixlore.dev>
References: <15616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15616#issuecomment-284631024
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem is that utillinux is installed by default and lacks all curses support

what you want is utillinuxCurses, but installing that causes collision warnings everywhere, and overriding will probably lead to a mass-rebuild
