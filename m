From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patchwork
Date: Mon, 12 Mar 2018 10:45:47 +0000
Message-ID: <35334.c372266272@nixpkgs.nixlore.dev>
In-Reply-To: <35334@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334#issuecomment-372266272
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I talked with @globin and @domenkozar yesterday, and they think we could have a combined yarn-packages.nix like we do for other languages. I think it's possible to do that, but due to the nature of NPM, it will have a lot more entries. The benefit is that we can probably share quite some dependencies between different electron apps.

I'll try my hand at packaging https://github.com/NixOS/nixpkgs/issues/32516 as well and see how much they have in common.
