From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyplot not working in ipython
Date: Sat, 29 Feb 2020 14:46:02 +0000
Message-ID: <80147.c592952477@nixpkgs.nixlore.dev>
In-Reply-To: <80147@nixpkgs.nixlore.dev>
References: <80147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80147#issuecomment-592952477
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think matplotlib should propagate the wrap Qt hook when Qt is included in matplotlib. In Python's `buildEnv` we should then include `qtWrapperArgs[@]`.
