From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gssapiauthentication on git package
Date: Tue, 06 Feb 2018 08:43:40 +0000
Message-ID: <30739.c363350634@nixpkgs.nixlore.dev>
In-Reply-To: <30739@nixpkgs.nixlore.dev>
References: <30739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30739#issuecomment-363350634
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have both `git` and `ssh` from `nix`, `ssh` enabled `withKerberos` and [`withGssapiFixes`)[https://github.com/NixOS/nixpkgs/blob/c1d9aff56e0ae52ee4705440fe09291a51e91977/pkgs/tools/networking/openssh/default.nix#L5]. `ssh` works flawlessly, but `git` emits these kinds of warnings.
