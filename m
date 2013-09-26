From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorandr: add autorandr an automatic display configuration selector
Date: Thu, 26 Sep 2013 10:49:10 +0000
Message-ID: <1013.c25158483@nixpkgs.nixlore.dev>
In-Reply-To: <1013@nixpkgs.nixlore.dev>
References: <1013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1013#issuecomment-25158483
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just to understand what happens in the "useDisper ? false"-case: for the
build disper is first instantiated, but not marked as a dependency and
thus collected on the next gc run?

i'll rig it up, with a useDisper parameter soon, please wait for it.
