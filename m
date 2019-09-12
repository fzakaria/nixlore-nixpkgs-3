From: "ecoughlan" <ecoughlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: fix build
Date: Thu, 12 Sep 2019 11:50:31 +0000
Message-ID: <67901.c530789581@nixpkgs.nixlore.dev>
In-Reply-To: <67901@nixpkgs.nixlore.dev>
References: <67901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67901#issuecomment-530789581
X-GitHub-Login: ecoughlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that is only 1.1.0 support, https://sourceforge.net/p/netatalk/code/ci/master/tree/libevent/ChangeLog (they actually use that as their main repo) indicates they bundle 2.0.18 of libevent, and libevent/libevent#402 shows a newer version that is 1.1.1 incompatible.
