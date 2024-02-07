From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify kernel build
Date: Wed, 07 Feb 2024 16:28:27 +0000
Message-ID: <2296.c1932420039@nixpkgs.nixlore.dev>
In-Reply-To: <2296@nixpkgs.nixlore.dev>
References: <2296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2296#issuecomment-1932420039
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still unnecessarily complicated after 10 years. Well...

For example: We have both `pkgs.linuxKernel.packages` and `pkgs.linuxPackages.kernel`
