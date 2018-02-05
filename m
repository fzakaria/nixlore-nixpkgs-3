From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terminal broken under NixOS-17.09.2826.5141f28405e
Date: Mon, 05 Feb 2018 00:06:13 +0000
Message-ID: <34364.c362951978@nixpkgs.nixlore.dev>
In-Reply-To: <34364@nixpkgs.nixlore.dev>
References: <34364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34364#issuecomment-362951978
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experienced this issue today on a fresh nixos-17.09 install. Neither backspace nor arrow keys would work in the Konsole. I could only mitigate the problem a little by using `export TERM=vt100`. I guess I'll give repairing the ncurses-path a try.
