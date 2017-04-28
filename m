From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Statically linking readline fails
Date: Fri, 28 Apr 2017 23:48:30 +0000
Message-ID: <25267.c298131008@nixpkgs.nixlore.dev>
In-Reply-To: <25267@nixpkgs.nixlore.dev>
References: <25267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25267#issuecomment-298131008
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc is very sensitive to the order of libraries and .o files

``gcc -static main.c -lreadline `` gives a very different error, i think its missing ncurses
