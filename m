From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: simplify derivation
Date: Tue, 03 Sep 2019 05:53:03 +0000
Message-ID: <67954.c527314613@nixpkgs.nixlore.dev>
In-Reply-To: <67954@nixpkgs.nixlore.dev>
References: <67954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67954#issuecomment-527314613
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I didn't know about the issue with `.git`, it feels redundant to provide the git tag and the git revision. I also think that is easier to make mistakes during version updates, since you need to manually track the version and the revision.

But after your comment I found #8567, feel free to close this PR since it could cause errors
