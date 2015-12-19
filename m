From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldWrapper tries to call non-existent binary when cross compiling
Date: Sat, 19 Dec 2015 17:12:36 +0000
Message-ID: <11834.c166004688@nixpkgs.nixlore.dev>
In-Reply-To: <11834@nixpkgs.nixlore.dev>
References: <11834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11834#issuecomment-166004688
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced I'm doing things correctly, as `cc-wrapper` is still injecting references to glibc to the clang arguments.
