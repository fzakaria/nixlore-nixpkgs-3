From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update ipfs to latest 0.4.x
Date: Fri, 02 Dec 2016 03:07:23 +0000
Message-ID: <16705.c264362107@nixpkgs.nixlore.dev>
In-Reply-To: <16705@nixpkgs.nixlore.dev>
References: <16705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16705#issuecomment-264362107
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR Yeah, please open a new issue. This is an old issue that was fixed with my commit you mentioned. A little bit more

I've just built ipfs on the current master successfully. You're probably on the release-16.09 branch where ipfs was broken for a while. We could try backporting the version bump and the fetchgx stuff. You could try and test that and open a PR if you have the time. ;)
