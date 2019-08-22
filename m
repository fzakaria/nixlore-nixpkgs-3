From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osslsigncode: init at unstable-2019-07-25
Date: Thu, 22 Aug 2019 18:02:03 +0000
Message-ID: <67237.r278591091@nixpkgs.nixlore.dev>
In-Reply-To: <67237@nixpkgs.nixlore.dev>
References: <67237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67237#pullrequestreview-278591091
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be simplified greatly by using the `autoreconfHook`.
