From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] anbox: init at 2018-10-07
Date: Sun, 30 Dec 2018 04:26:04 +0000
Message-ID: <48040.c450538425@nixpkgs.nixlore.dev>
In-Reply-To: <48040@nixpkgs.nixlore.dev>
References: <48040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48040#issuecomment-450538425
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work pretty well. Two questions right now: Why is the app privileged rather than running under another user? And two, have you gotten networking working. I can't seem to connect to anything on it.

There's some relevant issues. They're closed because they only come up on non-snap (i.e. unofficial) https://github.com/anbox/anbox/issues/882  https://github.com/anbox/anbox/issues/292
