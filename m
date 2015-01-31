From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for Zoneminder
Date: Sat, 31 Jan 2015 23:44:28 +0000
Message-ID: <5005.c72343048@nixpkgs.nixlore.dev>
In-Reply-To: <5005@nixpkgs.nixlore.dev>
References: <5005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5005#issuecomment-72343048
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wwat: Well, I hope you will not be able to push to _my private nixpkgs fork_ just by configuring something at _your end_ :-) (That would scare me...)

Are you saying VLC without live555 is the (indirect) reason for `lighttpd[21443]: (mod_fastcgi.c.2695) FastCGI-stderr: PHP message: ERR [socket_sendto( /tmp/zm/zms-500183s.sock ) failed: No such file or directory]`? Interesting.

Btw, I don't think you need that build.sh file; just put configurePhase = '' shell code here '' in the nix expression.
