From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python build support scripts uses bash 4 features, but stdenvNative may lack bash 4
Date: Fri, 06 Jun 2014 05:45:24 +0000
Message-ID: <2835.c45304833@nixpkgs.nixlore.dev>
In-Reply-To: <2835@nixpkgs.nixlore.dev>
References: <2835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2835#issuecomment-45304833
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, missed that, a vs A :-) 

Yeah, so the shell comes from the build environment afaict. It's probably a bad thing to use the native shell for that.

So :+1: on this being a bug.
