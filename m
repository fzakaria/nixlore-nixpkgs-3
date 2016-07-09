From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: fix etc priority
Date: Sat, 09 Jul 2016 11:44:35 +0000
Message-ID: <16730.c231530343@nixpkgs.nixlore.dev>
In-Reply-To: <16730@nixpkgs.nixlore.dev>
References: <16730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16730#issuecomment-231530343
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reviewed it some time ago, but it's difficult to catch all the changes because there's lots of moving lines around in play. I think it looks okay (there is an unreferenced derivation for testing left, but it can be fixup'ed). Testing in VM showed that all `fontconfig` settings now do apply, Infinality patch works and `conf.d` is properly populated. I think this is good to go, but I don't want to rush things too much -- if you think it needs more review or some of your staging patches overlap in scope with this, let's wait!
