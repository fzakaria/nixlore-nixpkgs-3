From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Symbola: bump from 7.17 to 7.18
Date: Tue, 23 Dec 2014 15:18:56 +0000
Message-ID: <5034.c67960807@nixpkgs.nixlore.dev>
In-Reply-To: <5034@nixpkgs.nixlore.dev>
References: <5034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5034#issuecomment-67960807
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, ah, I think that’s totally not great that both hinted and unhinted ttf’s are installed at the same time. How is it possible to chose which one I want? I guess, font config will just pick the first one in some order.

That’s unfortunate that this was merged without #3504.
