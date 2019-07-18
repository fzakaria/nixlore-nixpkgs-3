From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Support SMTP without pw in the store
Date: Thu, 18 Jul 2019 00:51:34 +0000
Message-ID: <64741.c512621843@nixpkgs.nixlore.dev>
In-Reply-To: <64741@nixpkgs.nixlore.dev>
References: <64741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64741#issuecomment-512621843
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ Thanks for contributing this.

@etu @Ma27 @kolaente @dasJ Someone here must be a `go` programmer, right? Think about how much our `preStart` script could be cleaned up if someone went ahead and finished implementing secret storage as per https://github.com/go-gitea/gitea/issues/4860#issuecomment-502909260 Any takers?
