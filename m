From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Sat, 08 Jun 2019 21:04:50 +0000
Message-ID: <62864.c500163622@nixpkgs.nixlore.dev>
In-Reply-To: <62864@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#issuecomment-500163622
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! I'll probably have sufficient time this weekend to actually try this out :+1: 

Regarding the implementation: I wonder if we want to generalize the code here as well. We currently have with this one at least four pending PRs for Matrix Bridges and all of them work pretty similar: #60151, #59211 and #62744. But this is probably out of scope and should be done in a different PR as soon as some of those are merged.

On a side note: In case you want to package the Slack integration for Matrix as well, you might want to have a look at the following stuff I've started a while ago:

* https://github.com/Ma27/nixpkgs/tree/package-matrix-appservice-slack (got bitten by https://github.com/matrix-org/matrix-appservice-slack/issues/125)
* https://github.com/Ma27/nixpkgs/commit/0b824affc1c73b46d74314b72664bdc06d7ccb0a (could receive message, but was unable to send them. I didn't figure out why until now).
