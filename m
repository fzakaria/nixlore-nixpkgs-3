From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile go project with cgo
Date: Wed, 02 Jan 2019 09:44:04 +0000
Message-ID: <52706.c450821015@nixpkgs.nixlore.dev>
In-Reply-To: <52706@nixpkgs.nixlore.dev>
References: <52706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52706#issuecomment-450821015
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that there is not much we can do about that but stop using `-i` in go, which is not useful anymore anyway: https://github.com/golang/go/issues/24674#issuecomment-379919460
