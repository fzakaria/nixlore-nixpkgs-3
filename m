From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ltrace does not show function calls to selfmade shared library
Date: Thu, 16 Aug 2018 22:48:13 +0000
Message-ID: <45152.c413707163@nixpkgs.nixlore.dev>
In-Reply-To: <45152@nixpkgs.nixlore.dev>
References: <45152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45152#issuecomment-413707163
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce on 18.03, but not on master.

Haven't checked but appears 3ecad270323a6f05879be9786579da6dd4ed91c3 isn't on 18.03 and may have fixed it.

Does using master resolve the issue for you? If so we may want to test if cherry-picking that commit to 18.03 works as well.

Hope this helps!
