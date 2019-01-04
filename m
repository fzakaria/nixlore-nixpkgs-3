From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closures of cross packages include build packages
Date: Fri, 04 Jan 2019 22:52:40 +0000
Message-ID: <53424.c451592828@nixpkgs.nixlore.dev>
In-Reply-To: <53424@nixpkgs.nixlore.dev>
References: <53424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53424#issuecomment-451592828
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding Python I'll be looking at https://github.com/NixOS/nixpkgs/issues/53320. Aside from that, there have been a couple of people working on the infrastructure. That is now in place, though some improvements are needed, such as patchShebangs https://github.com/NixOS/nixpkgs/issues/33956. 

But regarding the issue you've raised. It's matter of fixing expressions. They've never been written with cross-compilation in mind.
