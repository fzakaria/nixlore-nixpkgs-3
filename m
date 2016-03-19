From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby gems packaging: the howto seems not to work
Date: Sat, 19 Mar 2016 18:53:37 +0000
Message-ID: <14048.c198766028@nixpkgs.nixlore.dev>
In-Reply-To: <14048@nixpkgs.nixlore.dev>
References: <14048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14048#issuecomment-198766028
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the mean time I recommend that you look at the `cide` package as an example. Right now bundlerEnv bleeds some common bin files into the environment which creates some conflicts. I'm working on making a rubyPackage that will automates all of this.
