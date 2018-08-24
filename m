From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot have OpenCV binding for python 2 and python 3 active at the same time
Date: Fri, 24 Aug 2018 07:07:40 +0000
Message-ID: <45506.c415671930@nixpkgs.nixlore.dev>
In-Reply-To: <45506@nixpkgs.nixlore.dev>
References: <45506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45506#issuecomment-415671930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as the [manual](https://nixos.org/nixpkgs/manual/#using-python) tells you, you sould *always* use `python.withPackages`.
