From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib for Python 3.7 fails to install with a failure in building `hypothesis`
Date: Tue, 11 Dec 2018 14:07:45 +0000
Message-ID: <51869.c446214325@nixpkgs.nixlore.dev>
In-Reply-To: <51869@nixpkgs.nixlore.dev>
References: <51869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51869#issuecomment-446214325
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use `python36` on 18.09. If you absolutely need Python 3.7, then it's easiest to use the packages from the unstable channel.
