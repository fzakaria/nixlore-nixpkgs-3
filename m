From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg build fails on mac os x
Date: Fri, 07 Jun 2019 00:06:33 +0000
Message-ID: <60313.c499712757@nixpkgs.nixlore.dev>
In-Reply-To: <60313@nixpkgs.nixlore.dev>
References: <60313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60313#issuecomment-499712757
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisecting suggests it started with 77908680f27882f7312c5b2c3dd34264e437eb49 or 5c7ce21c5a592e3704af5d56fb0f5dffba928a78 (in the latter commit, indent fails to build, rather than getting the File name too long error, though)
