From: "fstamour" <fstamour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasional X server crashes
Date: Tue, 13 Dec 2016 16:42:23 +0000
Message-ID: <21026.c266790743@nixpkgs.nixlore.dev>
In-Reply-To: <21026@nixpkgs.nixlore.dev>
References: <21026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21026#issuecomment-266790743
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a computer in my living room with nixOS 16.09 on it. Since about a month every time I close the screen (the TV), the X server close itself. It does not segfault. 

But I have the same suspicious `remove device .... /dev/dri/card?` line in X11's logs.

Any idea what cause the `remove device` bit? Obviously, in my case, the "shotdowning" of the screen triggers that, but why? It might be related to what @mz-pdm have.
