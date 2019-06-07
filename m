From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg build fails on mac os x
Date: Fri, 07 Jun 2019 16:57:50 +0000
Message-ID: <60313.c499960843@nixpkgs.nixlore.dev>
In-Reply-To: <60313@nixpkgs.nixlore.dev>
References: <60313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60313#issuecomment-499960843
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if somebody could investigate how to disable just the problematic tests instead of completely turning them off with `doCheck = !stdenv.isDarwin`.
