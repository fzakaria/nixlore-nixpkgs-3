From: "rkrzr" <rkrzr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icepeak: init at 0.7.2
Date: Mon, 10 Feb 2020 08:40:12 +0000
Message-ID: <79155.c584012979@nixpkgs.nixlore.dev>
In-Reply-To: <79155@nixpkgs.nixlore.dev>
References: <79155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79155#issuecomment-584012979
X-GitHub-Login: rkrzr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, in general it is preferable to just get Haskell packages from Hackage (since the updating process is automatic).

Okay, I'll move forward with that then. Out of curiosity: How does the Hackage <-> Nixpkgs synchronizing process work? Does it simply pick the latest version on Hackage? Or does it also make use of Stackage snapshots somehow?
