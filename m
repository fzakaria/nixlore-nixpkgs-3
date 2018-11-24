From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib 2.2.3 fails to launch a plot window, under SageMath 8.4
Date: Sat, 24 Nov 2018 11:06:33 +0000
Message-ID: <50959.c441359860@nixpkgs.nixlore.dev>
In-Reply-To: <50959@nixpkgs.nixlore.dev>
References: <50959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50959#issuecomment-441359860
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes importing a python file will execute it. In libraries they usually just define stuff, but they can set the environment. cc @jtojnar who wrote `wrapGappHook`: would it be sensible to "inline" the wrapper inside matplotlib to ensure gtk can be used by all dependent packages ?
