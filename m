From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option to make dhcpcd non-blocking
Date: Tue, 11 Dec 2018 09:32:12 +0000
Message-ID: <50930.c446133492@nixpkgs.nixlore.dev>
In-Reply-To: <50930@nixpkgs.nixlore.dev>
References: <50930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50930#issuecomment-446133492
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@balsoft dhcpcd(8):     

> If any interface reports a working carrier then dhcpcd will try and obtain a lease before forking to the background, otherwise it will fork right away.  This behaviour can be modified with the -b, --background and -w, --waitip options.
