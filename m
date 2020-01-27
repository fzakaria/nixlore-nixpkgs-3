From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: add test and additional config options [WIP]
Date: Mon, 27 Jan 2020 14:37:07 +0000
Message-ID: <68884.c578777688@nixpkgs.nixlore.dev>
In-Reply-To: <68884@nixpkgs.nixlore.dev>
References: <68884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68884#issuecomment-578777688
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one pending issue:
    The thing I would love some input on is how we handle migration in case a custom dataDir was set in the past.

Secondly, I believe that tests are python only now, so those tests should be rewritten in python.
