From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP] Add: dunst service
Date: Fri, 24 Jun 2016 09:27:39 +0000
Message-ID: <11167.c228300455@nixpkgs.nixlore.dev>
In-Reply-To: <11167@nixpkgs.nixlore.dev>
References: <11167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11167#issuecomment-228300455
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is dunst forking itself by any chance? That would explain why maybe the parent would segfault but the child is still active.
