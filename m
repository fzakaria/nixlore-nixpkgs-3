From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: Improve startup performance
Date: Mon, 11 Jan 2016 15:02:14 +0000
Message-ID: <12321.c170580094@nixpkgs.nixlore.dev>
In-Reply-To: <12321@nixpkgs.nixlore.dev>
References: <12321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12321#issuecomment-170580094
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx I tested it the same way. By comparing the output of `gnuplot -e 'print system("echo $GDFONTPATH")'` on my machine. I am using Nix in single user mode on an opensuse installation.
