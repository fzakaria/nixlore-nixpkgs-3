From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GNOME 3 and Nvidia EGLStream
Date: Thu, 28 Oct 2021 01:13:59 +0000
Message-ID: <75131.c953422884@nixpkgs.nixlore.dev>
In-Reply-To: <75131@nixpkgs.nixlore.dev>
References: <75131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-953422884
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know? It doesn't really matter, we should still fix it? Like, the fundamental issue is that *we're simply not installing the Nvidia driver correctly for NixOS* when it comes to these important configuration JSON files.

Plus, it's not like everything is going to immediately switch to GBM, drop EGL, know about the env var, on and on. 

That, and the wiring for GBM is in that PR and I'm not splitting them apart at the current merge rate.
