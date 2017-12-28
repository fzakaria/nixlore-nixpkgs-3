From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Thu, 28 Dec 2017 23:45:23 +0000
Message-ID: <33106.c354375583@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354375583
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm so sorry to keep bugging you. If I may ask for one more favour could you explain how mount is not failing - it seems "/bin" is being mounted onto "nix" which doesn't appear to exist, with the error not being handled. If I strace that programme mount does indeed fail. If I mount "/bin" onto "bin" (created right before hand) it does list contents of that folder.
