From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling networking.networkmanager introduces 5s pause during boot
Date: Tue, 05 Sep 2017 14:50:13 +0000
Message-ID: <28987.c327200073@nixpkgs.nixlore.dev>
In-Reply-To: <28987@nixpkgs.nixlore.dev>
References: <28987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28987#issuecomment-327200073
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git bisect points to 72a64ea4f1f32d77b1fd34eb07efc904ae415f6b as the first bad commit, and indeed with that reverted on top of recent 17.09 the issue goes away.
@peterhoeg - any ideas what could be going on?
