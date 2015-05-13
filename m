From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin can't unpack nghttp2-0.7.13.tar.xz because there's no xz in stdenv
Date: Wed, 13 May 2015 18:50:23 +0000
Message-ID: <7825.c101774586@nixpkgs.nixlore.dev>
In-Reply-To: <7825@nixpkgs.nixlore.dev>
References: <7825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101774586
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely

On Wed, May 13, 2015 at 11:48 AM Eric Merritt notifications@github.com
wrote:

> @wkennington https://github.com/wkennington thats a fix to the symptom
> but not the underlying problem. That is, that is that, xz should be
> available earlier in the bootstrapping process. Should we open an issue for
> that?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101774013.
