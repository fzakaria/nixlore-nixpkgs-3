From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidance for packaging packages providing Python bindings
Date: Mon, 21 May 2018 18:47:02 +0000
Message-ID: <40835.c390746318@nixpkgs.nixlore.dev>
In-Reply-To: <40835@nixpkgs.nixlore.dev>
References: <40835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40835#issuecomment-390746318
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there is ```mkDerivation```, ```buildPythonPackage``` and ```buildPythonApplication```. There are also ```toPythonModule``` and ```toPythonApplication```. I'm a bit confused about when to use these.
