From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next: not allowed to refer to the following paths
Date: Mon, 19 Nov 2018 20:07:11 +0000
Message-ID: <50570.c440025009@nixpkgs.nixlore.dev>
In-Reply-To: <50570@nixpkgs.nixlore.dev>
References: <50570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50570#issuecomment-440025009
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with [`bc`](https://hydra.nixos.org/build/83679148/nixlog/2). Not sure why `flex` would end up in the RPATH though, as I assumed strictDeps would restrict nativeBuildInputs being added by eg. `ld-wrapper`.
