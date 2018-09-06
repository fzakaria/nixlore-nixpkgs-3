From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bjoern: init at 2.2.2
Date: Thu, 06 Sep 2018 05:53:23 +0000
Message-ID: <45557.c418973133@nixpkgs.nixlore.dev>
In-Reply-To: <45557@nixpkgs.nixlore.dev>
References: <45557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45557#issuecomment-418973133
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda The first test produces ugly messages that seem to a human user to cause errors, yet it appears that it's not considered a failure of the test itself. What do you think of such things? https://github.com/jonashaag/bjoern/issues/140#issuecomment-418972968

Also I'm assuming that if a command returned back a non-exit code of 0, the `checkPhase` would fail right?
