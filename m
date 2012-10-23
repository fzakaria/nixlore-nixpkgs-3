From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] making ati dirvers compile again
Date: Tue, 23 Oct 2012 21:39:42 +0000
Message-ID: <140.c9719243@nixpkgs.nixlore.dev>
In-Reply-To: <140@nixpkgs.nixlore.dev>
References: <140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140#issuecomment-9719243
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-) without the nixos patch it won't work. You need both: the nixos configuration and the driver (which is located at nixpkgs). You can also merge the other patch because that code will be used only when selecting the "ati_unfree" driver.

I agree with aszlig that the quality of the patch is not good. The last time it took me about one week to make it work at all - and a couple of month later it broke again due to kernel updates. I really can't afford providing the quality right now.

Please also mind the comments here - there are some more issues (such as slim not working)
https://github.com/NixOS/nixos/pull/39

Anyway I've been using it since I created the pull requests without additional issues.
