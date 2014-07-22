From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privoxy: upstart to systemd conversion, actions file editing
Date: Tue, 22 Jul 2014 18:45:49 +0000
Message-ID: <3344.c49782807@nixpkgs.nixlore.dev>
In-Reply-To: <3344@nixpkgs.nixlore.dev>
References: <3344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3344#issuecomment-49782807
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice overview in the PR message. IMHO, this text should go in the commit message too. (If it was in the commit message to begin with, you'd get the PR message "for free".)

Remember that types.string is deprecated. Use types.str/lines/path instead.
