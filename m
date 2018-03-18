From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtbase: force to use bash in glibc system() and popen() calls
Date: Sun, 18 Mar 2018 12:29:15 +0000
Message-ID: <37082.c373994705@nixpkgs.nixlore.dev>
In-Reply-To: <37082@nixpkgs.nixlore.dev>
References: <37082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37082#issuecomment-373994705
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I never said it was. As I said, I'd be in favor of such an effort and even reimplement it myself *if it were acceptable*. Given that it's not, patching qmake (or wrapping it with some LD_PRELOAD or whatever) is the right way to go.
