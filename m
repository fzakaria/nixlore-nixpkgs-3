From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a common mkOverride for python
Date: Mon, 11 Mar 2019 13:45:08 +0000
Message-ID: <57124.c471543930@nixpkgs.nixlore.dev>
In-Reply-To: <57124@nixpkgs.nixlore.dev>
References: <57124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57124#issuecomment-471543930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also against adding this to `pythonPackages` since it's really not very general (it requires the use of `fetchPypi`) and very easy to write yourself.
