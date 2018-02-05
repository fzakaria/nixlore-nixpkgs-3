From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendropy: init at 4.3.0
Date: Mon, 05 Feb 2018 23:48:29 +0000
Message-ID: <34533.r94184253@nixpkgs.nixlore.dev>
In-Reply-To: <34533@nixpkgs.nixlore.dev>
References: <34533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34533#pullrequestreview-94184253
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just move the `rm` command to `prePatch` and then this should be good to go.
