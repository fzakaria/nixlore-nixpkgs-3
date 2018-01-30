From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python27Packages.faulthandler fails to build
Date: Tue, 30 Jan 2018 12:51:39 +0000
Message-ID: <34415.c361584110@nixpkgs.nixlore.dev>
In-Reply-To: <34415@nixpkgs.nixlore.dev>
References: <34415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34415#issuecomment-361584110
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that patch will work. It accepts `python2` but not `python2.7`.
