From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Azure image
Date: Mon, 16 Feb 2015 17:45:13 +0000
Message-ID: <3986.c74546523@nixpkgs.nixlore.dev>
In-Reply-To: <3986@nixpkgs.nixlore.dev>
References: <3986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3986#issuecomment-74546523
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not about packaging it, but that it needs heavy patching in so 
many places. Thus, not only it's a headache, but everytime there's a new 
release, there's quite some work to do review the patch.

I have opted for now for a dumb solution which at least ensures the image 
boots and is reachable.

Of course this isn't the final decision or anything. This is a bare minimum 
which doesn't look too ugly and unblocks the development.
