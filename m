From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basename of current directory goes into derivation
Date: Mon, 03 Apr 2017 00:06:41 +0000
Message-ID: <24575.c291024866@nixpkgs.nixlore.dev>
In-Reply-To: <24575@nixpkgs.nixlore.dev>
References: <24575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24575#issuecomment-291024866
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that I can work around it with

Hmm no, that's not it yet. This sets the directory name inside the build directory to something fixed, but the derivation is still different.
