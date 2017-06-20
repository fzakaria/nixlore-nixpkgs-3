From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of depending on OSXPrivateSDK headers in runtime closures
Date: Tue, 20 Jun 2017 09:39:09 +0000
Message-ID: <26710.c309700561@nixpkgs.nixlore.dev>
In-Reply-To: <26710@nixpkgs.nixlore.dev>
References: <26710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26710#issuecomment-309700561
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was able to solve the issue by just deleting 5 files: https://gist.github.com/cleverca22/af72df113ec7c49ac2377753db819c1a#file-gistfile1-nix-L5-L14

but i have no idea what builds that might break, all i can say is that purescript still built and worked
