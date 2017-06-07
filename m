From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 1.0.2k -> 1.0.2l
Date: Wed, 07 Jun 2017 12:00:55 +0000
Message-ID: <26435.c306773605@nixpkgs.nixlore.dev>
In-Reply-To: <26435@nixpkgs.nixlore.dev>
References: <26435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26435#issuecomment-306773605
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz I was unsure. So until 1.1.0 is our default (there is a PR for this), 1.0.2 is a mass-rebuild and hence goes to staging, while 1.1.0 goes to master, correct? Once 1.1.0 is our default, the roles switch.
Should we cherry-pick 1.1.0 into stable?!
