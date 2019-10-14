From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustracer: 2.1.22 -> 2.1.27
Date: Mon, 14 Oct 2019 09:06:33 +0000
Message-ID: <70506.c541566500@nixpkgs.nixlore.dev>
In-Reply-To: <70506@nixpkgs.nixlore.dev>
References: <70506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70506#issuecomment-541566500
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We actually reverted the rustc backport in 19.03 again. But this fix should be also backported in case we try it another time.
