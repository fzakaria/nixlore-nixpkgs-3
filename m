From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins: rework environment handling
Date: Tue, 06 Oct 2015 13:11:02 +0000
Message-ID: <10227.c145851958@nixpkgs.nixlore.dev>
In-Reply-To: <10227@nixpkgs.nixlore.dev>
References: <10227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10227#issuecomment-145851958
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I guess picking specific variables is best, so that jenkins doesn't run with stale/incorrect environment if user updates his/her config. Jenkins will still be "affected" by other modules, but IMHO, that's desirable here.
