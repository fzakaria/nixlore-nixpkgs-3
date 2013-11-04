From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Mon, 04 Nov 2013 12:16:40 +0000
Message-ID: <1157.c27681028@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27681028
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just speculating (I don't access to Darwin), but my guess is that the latest MacOS X changed in a way that affects those Nix builds, i.e. by using different a different `ld`. If that is true, then Nix needs to address this issue somehow. I wouldn't close this ticket until someone has come up with some reasonable explanation of why these link errors occur.
