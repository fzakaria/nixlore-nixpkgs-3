From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pgsidekick: init at unstable-2014-11-23
Date: Fri, 22 Nov 2019 11:25:44 +0000
Message-ID: <73720.r321485250@nixpkgs.nixlore.dev>
In-Reply-To: <73720@nixpkgs.nixlore.dev>
References: <73720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73720#pullrequestreview-321485250
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package looks simple enough. I appreciate the test, though I'm not sure what the policy on having tests for applications is... I'm under the impression that usually we don't have tests for applications unless we have specific reasons to do so... I bet @worldofpeace would know the answer to that :smile:

Maybe @danbst, being one of our resident `postgres` experts, could give this PR a quick look over, but I think after we hear back on the testyou might just drop it (or keep it?) and we're good to go.

BTW if you end up keeping the test you'll need to add the test to the list of all tests so our bot can run it.
