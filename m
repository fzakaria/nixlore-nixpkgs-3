From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R arrow package
Date: Sat, 25 Apr 2020 12:13:58 +0000
Message-ID: <81761.c619370313@nixpkgs.nixlore.dev>
In-Reply-To: <81761@nixpkgs.nixlore.dev>
References: <81761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81761#issuecomment-619370313
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reading https://arrow.apache.org/docs/r/articles/install.html#how-dependencies-are-resolved, I don't think it is possible to build `rPackages.arrow` in such a way that it always finds the `arrow-cpp` installation. 

I have a workaround now. https://gist.github.com/Zhen-hao/8bdc7b2afe10f270f3f7e280a89c5ef0
if the arrow library is not working in the shell, just manually install the same version one more time.
