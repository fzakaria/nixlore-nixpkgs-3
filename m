From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 1.4.0 -> 1.5.0
Date: Sat, 03 Jun 2017 05:55:02 +0000
Message-ID: <26322.c305953864@nixpkgs.nixlore.dev>
In-Reply-To: <26322@nixpkgs.nixlore.dev>
References: <26322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26322#issuecomment-305953864
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right.

The radare2 Makefile says:

        ln -fs "${PWD}/sys/indent.sh" "${DESTDIR}${BINDIR}/r2-indent"
        ln -fs "${PWD}/sys/r2-docker.sh" "${DESTDIR}${BINDIR}/r2-docker"

so I guess that is where it goes wrong.
